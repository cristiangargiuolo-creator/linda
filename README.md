# Body-Tracking Audiovisual Glitch System

An interactive real-time performance system for Max/MSP/Jitter that responds to body movements captured via webcam. Body movements trigger audio and video glitch effects on a 3D face render.

## System Overview

```
┌──────────────────┐     ┌──────────────────┐     ┌──────────────────┐
│  BODY TRACKING   │────▶│  AUDIO ENGINE    │────▶│  Audio Output    │
│  (cv.jit)        │     │  (Granular)      │     │  (DAC~)          │
│                  │     │                  │     │                  │
│  • Z-axis motion │     │  • Buffer freeze │     └──────────────────┘
│  • Arm activity  │     │  • Stutter       │
└──────────────────┘     │  • Scrub         │
         │               └──────────────────┘
         │
         ▼
┌──────────────────┐     ┌──────────────────┐
│  VIDEO ENGINE    │────▶│  Display Output  │
│  (jit.gl)        │     │  (jit.window)    │
│                  │     │                  │
│  • 3D face model │     └──────────────────┘
│  • GLSL shaders  │
│  • Post-process  │
└──────────────────┘
```

## Features

### Body Tracking
- **Z-axis Detection**: Forward/backward movement detected via face size changes
- **Arm Activity**: Motion detection in left/right ROIs (regions of interest)
- **Calibration**: One-click calibration for different distances
- **Smoothing**: Adjustable temporal smoothing to reduce noise

### Audio Glitch Effects
- **Granular Synthesis**: 16-voice polyphonic grain engine
- **Buffer Freeze**: Locks playhead position at high intensity
- **Stutter/Repeat**: Rapid position jumps creating stutter effects
- **Pitch Randomization**: Random pitch variation per grain
- **Reverse Playback**: Probability-based reverse grain playback
- **Position Scrubbing**: Noise-based buffer position modulation

### Video Glitch Effects
- **Vertex Displacement**: Perlin noise-based mesh deformation
- **Chromatic Aberration**: RGB channel separation
- **Scanlines**: CRT-style horizontal scan effect
- **Digital Noise**: Random pixel artifacts
- **Color Corruption**: Channel swapping and bit depth reduction
- **Block Glitches**: Rectangular corruption regions

## File Structure

```
linda/
├── main.maxpat           # Main patch with UI
├── p_body_tracking.maxpat # Body tracking module
├── p_audio_engine.maxpat  # Audio processing module
├── p_video_render.maxpat  # 3D rendering module
├── p_grain.maxpat         # Granular synthesis voice (poly~)
├── glitch.jxs             # Combined GLSL shader
├── glitch_vertex.jxs      # Vertex displacement shader
├── glitch_fragment.jxs    # Fragment post-processing shader
├── presets.json           # Preset configurations
└── README.md              # This file
```

## Requirements

### Software
- Max/MSP 8.5+ (or Max 8.x)
- cv.jit external package (for body tracking)
- OpenGL 3.3+ compatible graphics

### Hardware
- Webcam (720p or higher recommended)
- Audio interface (optional, built-in audio works)
- Graphics card with OpenGL 3.3 support

## Installation

1. **Install cv.jit**:
   - Open Max Package Manager
   - Search for "cv.jit"
   - Install the cv.jit package

2. **Copy Files**:
   - Place all files in your Max search path, or
   - Open `main.maxpat` from the project folder

3. **Add 3D Model** (optional):
   - Place a `.obj` face model named `face_default.obj` in the project folder
   - Or use the file browser to load any OBJ model

4. **Add Audio File**:
   - Click "Load File" in the Audio Engine panel
   - Select any audio file (WAV, AIFF, MP3)

## Quick Start

1. **Open `main.maxpat`** in Max/MSP

2. **Enable DSP**: Click the speaker icon (bottom right)

3. **Enable Tracking**: Toggle "Enable Tracking" in the Body Tracking panel

4. **Load Audio**: Click "Load File" and select an audio file

5. **Enable Audio**: Toggle "Play Audio"

6. **Enable Video**: Toggle "Enable Render"

7. **Calibrate**: Stand at your performance position, click "Calibrate"

8. **Perform**: Move forward/backward for audio glitches, move arms for video glitches

## Controls

### Body Tracking Panel
| Control | Description |
|---------|-------------|
| Enable Tracking | Start/stop webcam capture and tracking |
| Calibrate | Set reference position (stand still, click) |
| Sensitivity | Tracking responsiveness (0-1) |
| Smoothing | Temporal averaging (0=responsive, 1=smooth) |
| Debug View | Show tracking visualization |

### Audio Engine Panel
| Control | Description |
|---------|-------------|
| Play Audio | Start/stop audio playback |
| Load File | Open audio file dialog |
| Volume | Master output level (0-1) |
| Audio Glitch Intensity | Glitch effect multiplier (0-2) |
| Safe Mode | Disable audio glitches for testing |

### Video Engine Panel
| Control | Description |
|---------|-------------|
| Enable Render | Start/stop 3D rendering |
| Fullscreen | Toggle fullscreen display |
| Video Glitch Intensity | Glitch effect multiplier (0-2) |
| FPS | Current frame rate display |
| Safe Mode | Disable video glitches for testing |

### Presets
- Click preset slots to recall saved configurations
- Use Save/Load buttons for file-based presets

## Presets

| # | Name | Description |
|---|------|-------------|
| 1 | Default | Balanced settings |
| 2 | Subtle | Minimal effects |
| 3 | Intense | Strong glitches |
| 4 | Audio Focus | Audio emphasis |
| 5 | Video Focus | Video emphasis |
| 6 | Performance | Fullscreen mode |
| 7 | Debug | Testing mode |
| 8 | Safe | Glitches disabled |

## Signal Flow

### Z-Axis to Audio
```
Face Size → Normalize → Velocity → Deadzone → Smooth → Audio Glitch Amount
```

### Arm Motion to Video
```
Frame Diff → ROI Extract → Mean Activity → Combine → Deadzone → Smooth → Video Glitch Amount
```

## Customization

### Adding Custom 3D Models
1. Export model as OBJ format
2. Ensure normals are included
3. Place in project folder or use file dialog
4. Model should be centered at origin

### Modifying Shaders
1. Edit `glitch.jxs` for combined effects
2. Shader parameters are controlled via `param` messages
3. Key uniforms:
   - `glitch_amount`: Master intensity (0-1)
   - `time`: Animation time
   - `displacement_amount`: Vertex offset amount
   - `chromatic_offset`: RGB separation
   - `scanline_intensity`: Scanline visibility

### Audio File Requirements
- Supported formats: WAV, AIFF, MP3
- Recommended: 48kHz stereo
- Buffer size: Up to 60 seconds

## Troubleshooting

### No Webcam Image
- Check webcam is connected
- Ensure no other application is using the camera
- Try `open` message to `jit.grab`

### Poor Tracking
- Improve lighting (even, front-lit)
- Ensure face is visible and centered
- Increase sensitivity if movements aren't detected
- Decrease sensitivity if too jittery

### Audio Clicks/Pops
- Increase audio buffer size (Options > Audio Status)
- Reduce grain rate
- Check CPU usage

### Low FPS
- Reduce window size
- Disable FSAA in `jit.world`
- Simplify 3D model
- Close other GPU-intensive applications

### Shaders Not Loading
- Ensure shader files are in Max search path
- Check OpenGL version (3.3+ required)
- Look for errors in Max console

## Performance Tips

1. **Calibrate** at your performance distance before starting
2. **Test** with Safe Mode enabled first
3. **Use presets** for quick changes during performance
4. **Monitor FPS** to ensure smooth playback
5. **Start subtle** and increase intensity gradually

## Credits

Developed for interactive audiovisual performance.

## License

This project is provided for educational and artistic purposes.
