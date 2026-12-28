<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>GBSC</title>
    <link rel="manifest" href="${manifest}" />
    <style>
      ${styles}
    </style>
    <meta name="apple-mobile-web-app-capable" content="yes" />
    <link rel="icon" type="image/png" href="${favicon}" />
    <link rel="apple-touch-icon" href="${icon1024}" />
    <meta name="apple-mobile-web-app-status-bar-style" content="black" />
    <meta
      name="viewport"
      content="viewport-fit=cover, user-scalable=no, width=device-width, initial-scale=1, maximum-scale=1"
    />
    <script>
      // apply a saved monochrome setting before anything is drawn
      try {
        var saved = localStorage.getItem("gbs-color");
        if (saved === "#cdcdcd" || saved === "#ebebeb") {
          var style = document.documentElement.style;
          style.setProperty("--color-primary", "#cdcdcd");
          style.setProperty("--color-primary-rgba", "205, 205, 205");
        }
      } catch (e) {}
    </script>
  </head>
  <body tabindex="0" class="gbs-output-hide">
    <!-- first in the page, so it covers everything while the rest arrives -->
    <div class="gbs-loader"></div>
    <div class="gbs-container">
      <div class="gbs-menu">
        <svg
          version="1.0"
          xmlns="http://www.w3.org/2000/svg"
          viewBox="0,0,284,99"
          class="gbs-menu__logo"
        >
          <path
            fill-rule="evenodd"
            clip-rule="evenodd"
            style="fill: var(--color-primary)"
            d="M270.062 75.08V60.242h-17.04v10.079c0 2.604-2.67 5.02-5.075 5.02h-20.529c-4.983 0-5.43-4.23-5.43-8.298v-37.93c0-2.668 1.938-4.863 4.88-4.863h20.995c2.684 0 5.158 1.492 5.158 4.482V38.86h17.04V27.63c0-7.867-4.26-15.923-13.039-15.923H221.19c-7.309 0-15.604 4.235-15.604 12.652v50.387c0 6.508 4.883 13.068 12.42 13.068h38.47c6.606 0 13.587-5.803 13.587-12.734zM190.488 5.562H6.617L6.585 91.91h183.91l-.007-86.348z"
          />
          <text
            transform="translate(12.157 81.95)"
            fill="#010101"
            font-family="'AmsiPro-BoldItalic'"
            font-size="92.721"
            letter-spacing="-9"
          >
            GBS
          </text>
          <g>
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              fill="#010101"
              d="M586.93 97.986H303.464V0h283.464v97.986z"
            />
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              fill="#FFF"
              d="M573.526 75.08V60.242h-17.04v10.079c0 2.604-2.669 5.02-5.075 5.02h-20.528c-4.984 0-5.43-4.23-5.43-8.298v-37.93c0-2.668 1.937-4.863 4.88-4.863h20.995c2.683 0 5.157 1.492 5.157 4.482V38.86h17.04V27.63c0-7.867-4.26-15.923-13.038-15.923h-35.833c-7.31 0-15.605 4.235-15.605 12.652v50.387c0 6.508 4.884 13.068 12.42 13.068h38.471c6.606 0 13.586-5.803 13.586-12.734zM493.953 5.562H310.08l-.032 86.348h183.91l-.006-86.348z"
            />
            <text
              transform="translate(315.621 81.95)"
              fill="#010101"
              font-family="'AmsiPro-BoldItalic'"
              font-size="92.721"
              letter-spacing="-9"
            >
              GBS
            </text>
          </g>
        </svg>
        <button
          gbs-section="presets"
          class="gbs-button gbs-button__menu gbs-icon"
          active
        >
          input
        </button>
        <button
          gbs-section="control"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          control_camera
        </button>
        <button
          gbs-section="filters"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          blur_on
        </button>
        <button
          gbs-section="preferences"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          tune
        </button>
        <button
          gbs-section="developer"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          <svg class="gbs-wrench" viewBox="0 0 24 24">
            <path d="M22.7 19l-9.1-9.1c.9-2.3.4-5-1.5-6.9-2-2-5-2.400-7.4-1.3L9 6 6 9 1.6 4.7C.4 7.100.9 10.1 2.9 12.1c1.900 1.9 4.600 2.400 6.900 1.500l9.100 9.100c.4.400 1 .4 1.4 0l2.300-2.300c.5-.4.5-1.1.1-1.4z" />
          </svg>
        </button>
        <button
          gbs-section="system"
          class="gbs-button gbs-button__menu gbs-icon"
        >
          <svg class="gbs-chip" viewBox="0 0 24 24">
            <path d="M6 6h12v12H6zM10 10h4v4h-4zM9 6V2.5M12 6V2.5M15 6V2.5M9 21.500V18M12 21.5V18M15 21.5V18M6 9H2.5M6 12H2.5M6 15H2.5M21.5 9H18M21.5 12H18M21.5 15H18" />
          </svg>
        </button>
      </div>
      <div class="gbs-scroll">
        <section name="presets">
          <fieldset class="gbs-fieldset gbs-info">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <svg class="gbs-svg" viewBox="0 0 24 24"><path d="M3 10v4M6.5 7v10M10 10v5M13.5 3v18M17 8v7M20.5 11v2" /></svg>
              <div>Signal</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li>What the GBS is receiving and what it is sending to your display, with the refresh rate.</li>
            </ul>
            <dl>
              <dt>Input</dt><dd gbs-info="input">-</dd>
              <dt>Output</dt><dd gbs-info="output">-</dd>
            </dl>
          </fieldset>
          <fieldset class="gbs-fieldset" style="padding: 8px 2px">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">aspect_ratio</div>
              <div>Output</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li>Choose an output resolution from these presets.</li>
              <li>Your selection will also be used for startup. 1280x960 is recommended for NTSC sources, 1280x1024 for PAL.
              </li>
              <li>Use the "Matched Presets" option to switch between the two automatically (Settings tab)
              </li>
              <li>Selecting a resolution also makes it the new startup preset.</li>
              <li>15KHz: scales the picture down to a 15 kHz signal for CRT TVs and arcade monitors. Most PC monitors cannot display it.</li>
              <li>Pass Through: sends the console's signal out without scaling. Your display must accept that signal as it is.</li>
            </ul>
            <div class="gbs-resolution">
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="s"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1920x1080"
                gbs-role="preset"
              >
                1920 <span>x1080</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="p"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1280x1024"
                gbs-role="preset"
              >
                1280 <span>x1024</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="f"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1280x960"
                gbs-role="preset"
              >
                1280 <span>x960</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="g"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button1280x720"
                gbs-role="preset"
              >
                1280 <span>x720</span>
              </button>
              <button
                class="gbs-button gbs-button__resolution"
                gbs-message="h"
                gbs-message-type="user"
                gbs-click="normal"
                gbs-element-ref="button720x480"
                gbs-role="preset"
              >
                480p 576p
              </button>
              <button
                gbs-message="L"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__resolution gbs-button__resolution--center gbs-button__secondary"
                gbs-element-ref="button15kHzScaleDown"
                gbs-role="preset"
              >
                <div class="gbs-icon">tv</div>
                <div>15KHz</div>
              </button>
              <button
                gbs-message="K"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__resolution gbs-button__resolution--center gbs-button__secondary"
                gbs-element-ref="buttonSourcePassThrough"
                gbs-role="preset"
              >
                <div class="gbs-icon">swap_calls</div>
                <div class="gbs-button__resolution--pass-through">
                  Pass Through
                </div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset presets">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">input</div>
              <div>Presets</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li>New preset saves the current settings under a new name.</li>
              <li>The highlighted preset is the one on screen. The highlight goes away once you change the picture.</li>
              <li>Tap a preset to select it, then load, save over it, rename or delete it.</li>
              <li>The small text shows the output saved for each input: PAL (576i), NTSC (480i), 480p and so on. To add one, switch to that input, select the preset and save to it.</li>
              <li>The selected preset is also the one used at startup.</li>
            </ul>
            <div class="gbs-presets" gbs-slot-html></div>
            <div class="gbs-presets__empty" gbs-presets-empty hidden>No presets yet. Set up your picture, then tap new preset.</div>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control-action gbs-button__secondary"
                onclick="loadPreset()"
              >
                <div class="gbs-icon">play_arrow</div>
                <div>load preset</div>
              </button>
              <button
                class="gbs-button gbs-button__control-action gbs-button__secondary"
                onclick="savePreset()"
              >
                <svg class="gbs-floppy" viewBox="0 0 24 24"><path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z" /></svg>
                <div>save to preset</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control-action gbs-button__secondary"
                onclick="newPreset()"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>new preset</div>
              </button>
              <button
                class="gbs-button gbs-button__control-action gbs-button__secondary"
                onclick="renamePreset()"
              >
                <div class="gbs-icon">edit</div>
                <div>edit name</div>
              </button>
              <button
                class="gbs-button gbs-button__control-action gbs-button__secondary"
                onclick="deletePreset()"
              >
                <div class="gbs-icon">delete_outline</div>
                <div>delete preset</div>
              </button>
            </div>
          </fieldset>
        </section>

        <section name="control" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">wb_sunny</div>
              <div>ADC Gain (brightness)</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li>ADC Gain sets how strongly the console's signal is amplified as it is digitised (the input side). Too low looks dim. Too high clips bright areas to flat white and that detail is lost.</li>
              <li>This differs from Brightness in Picture Color (Filters tab), which shifts the already digitised picture lighter or darker on the way out. It mostly changes how dark blacks look and cannot bring back clipped detail.</li>
              <li>Set ADC Gain first, then fine tune with Brightness.</li>
              <li>Gain +/- adjusts the gain for the currently loaded preset.</li>
              <li>Auto Gain raises the gain until bright areas show as white, and lowers it when clipping is detected. Calibrate for a few seconds on a white screen.</li>
            </ul>
            <div class="gbs-flex gbs-margin__bottom--16">
              <button
                gbs-message="o"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>gain</div>
              </button>
              <button
                gbs-message="n"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>gain</div>
              </button>
              <button
                gbs-message="T"
                gbs-message-type="action"
                gbs-click="normal"
                gbs-toggle="adcAutoGain"
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">brightness_auto</div>
                <div>Auto Gain</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset gbs-controls">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">control_camera</div>
              <div>Picture Control</div>
            </legend>
              <div class="gbs-dpad">
                <button class="gbs-button gbs-dpad__left" gbs-control-key="left" aria-label="left">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M20 12H4M10 6l-6 6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__right" gbs-control-key="right">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M4 12h16M14 6l6 6-6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__up" gbs-control-key="up" aria-label="up">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 20V4M6 10l6-6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__down" gbs-control-key="down" aria-label="down">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 4v16M6 14l6 6 6-6" /></svg>
                </button>
              </div>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control"
                gbs-control-target="move"
                active
              >
                <div class="gbs-icon">open_with</div>
                <div>move</div>
              </button>
              <button
                class="gbs-button gbs-button__control"
                gbs-control-target="scale"
              >
                <div class="gbs-icon">zoom_out_map</div>
                <div>scale</div>
              </button>
              <button
                class="gbs-button gbs-button__control"
                gbs-control-target="borders"
              >
                <div class="gbs-icon">crop_free</div>
                <div>borders</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset gbs-controls__desktop">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">control_camera</div>
              <div>Picture Control</div>
            </legend>
              <div class="gbs-dpad">
                <div class="gbs-dpad__label">Position</div>
                <button class="gbs-button gbs-dpad__left" gbs-message="7" gbs-message-type="action" gbs-click="repeat" aria-label="left">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M20 12H4M10 6l-6 6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__right" gbs-message="6" gbs-message-type="action" gbs-click="repeat">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M4 12h16M14 6l6 6-6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__up" gbs-message="*" gbs-message-type="action" gbs-click="repeat" aria-label="up">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 20V4M6 10l6-6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__down" gbs-message="/" gbs-message-type="action" gbs-click="repeat" aria-label="down">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 4v16M6 14l6 6 6-6" /></svg>
                </button>
              </div>
              <div class="gbs-dpad">
                <div class="gbs-dpad__label">Scale</div>
                <button class="gbs-button gbs-dpad__left" gbs-message="h" gbs-message-type="action" gbs-click="repeat" aria-label="left">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M20 12H4M10 6l-6 6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__right" gbs-message="z" gbs-message-type="action" gbs-click="repeat">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M4 12h16M14 6l6 6-6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__up" gbs-message="4" gbs-message-type="action" gbs-click="repeat" aria-label="up">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 20V4M6 10l6-6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__down" gbs-message="5" gbs-message-type="action" gbs-click="repeat" aria-label="down">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 4v16M6 14l6 6 6-6" /></svg>
                </button>
              </div>
              <div class="gbs-dpad">
                <div class="gbs-dpad__label">Borders</div>
                <button class="gbs-button gbs-dpad__left" gbs-message="B" gbs-message-type="user" gbs-click="repeat" aria-label="left">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M20 12H4M10 6l-6 6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__right" gbs-message="A" gbs-message-type="user" gbs-click="repeat">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M4 12h16M14 6l6 6-6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__up" gbs-message="C" gbs-message-type="user" gbs-click="repeat" aria-label="up">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 20V4M6 10l6-6 6 6" /></svg>
                </button>
                <button class="gbs-button gbs-dpad__down" gbs-message="D" gbs-message-type="user" gbs-click="repeat" aria-label="down">
                  <svg class="gbs-dpad__arrow" viewBox="0 0 24 24"><path d="M12 4v16M6 14l6 6 6-6" /></svg>
                </button>
              </div>
          </fieldset>

          <!-- <fieldset class="gbs-fieldset controls-desktop">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">control_camera</div>
              <div>Picture Control</div>
            </legend>
            <div class="">
              <button active class="gbs-button direction">
                <div class="gbs-icon">open_with</div>
                <div>move</div>
              </button>
              <div class="keyboard">
                <div>
                  <button
                    gbs-message="7"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_left
                  </button>
                  <button
                    gbs-message="*"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_up
                  </button>
                  <button
                    gbs-message="6"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_right
                  </button>
                </div>

                <div class="gbs-margin__bottom--16">
                  <button class="gbs-button gbs-icon" disabled>
                    south_west
                  </button>
                  <button
                    gbs-message="/"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_down
                  </button>
                  <button class="gbs-button gbs-icon" disabled>
                    south_east
                  </button>
                </div>
              </div>
            </div>
            <div class="">
              <button class="gbs-button direction" active>
                <div class="gbs-icon">zoom_out_map</div>
                <div>scale</div>
              </button>
              <div class="keyboard">
                <div>
                  <button
                    gbs-message="h"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_left
                  </button>
                  <button
                    gbs-message="4"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_up
                  </button>
                  <button
                    gbs-message="z"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_right
                  </button>
                </div>

                <div class="gbs-margin__bottom--16">
                  <button class="gbs-button gbs-icon" disabled>
                    south_west
                  </button>
                  <button
                    gbs-message="5"
                    gbs-message-type="action"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_down
                  </button>
                  <button class="gbs-button gbs-icon" disabled>
                    south_east
                  </button>
                </div>
              </div>
            </div>
            <div class="">
              <button class="gbs-button direction" active>
                <div class="gbs-icon">crop_free</div>
                <div>borders</div>
              </button>
              <div class="keyboard">
                <div>
                  <button
                    gbs-message="B"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_left
                  </button>
                  <button
                    gbs-message="C"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_up
                  </button>
                  <button
                    gbs-message="A"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_right
                  </button>
                </div>

                <div class="gbs-margin__bottom--16">
                  <button class="gbs-button gbs-icon" disabled>
                    south_west
                  </button>
                  <button
                    gbs-message="D"
                    gbs-message-type="user"
                    gbs-click="repeat"
                    class="gbs-button gbs-icon gbs-button__secondary"
                  >
                    keyboard_arrow_down
                  </button>
                  <button class="gbs-button gbs-icon" disabled>
                    south_east
                  </button>
                </div>
              </div>
            </div>
          </fieldset> -->
        </section>

        <section name="filters" hidden>
          <fieldset class="gbs-fieldset filters">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">blur_on</div>
              <div>Filters</div>
            </legend>
            <div class="gbs-margin__bottom--16">
              <div class="gbs-flex gbs-margin__bottom--16">
                <button
                  gbs-message="7"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle="scanlines"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">gradient</div>
                  <div>scanlines</div>
                </button>
                <button
                  gbs-message="K"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-button gbs-button__control"
                >
                  <div class="gbs-icon">gradientbolt</div>
                  <div>intensity</div>
                </button>
                <button
                  gbs-message="m"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle="vdsLineFilter"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">power_input</div>
                  <div>line filter</div>
                </button>
              </div>
              <ul class="gbs-help">
                <!-- prettier-ignore -->
                <li>Scanlines only work with 240p sources, or 480i with Bob deinterlacing.</li>
                <li>Line Filter eliminates blocky-pixel artifacts when upscaling beyond 480p, and is recommended.</li>
              </ul>
              <div class="gbs-flex">
                <button
                  gbs-message="f"
                  gbs-message-type="action"
                  gbs-click="normal"
                  gbs-toggle="peaking"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">blur_linear</div>
                  <div>peaking</div>
                </button>
                <button
                  gbs-message="V"
                  gbs-message-type="action"
                  gbs-click="normal"
                  gbs-toggle="step"
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">grain</div>
                  <div>step response</div>
                </button>
              </div>
              <ul class="gbs-help">
                <!-- prettier-ignore -->
                <li>Peaking increases contrast around horizontal brightness steps, and is recommended.</li>
                <li>Step Response increases the sharpness of horizontal color steps, and is recommended.</li>
              </ul>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">invert_colors</div>
              <div>Picture Color</div>
            </legend>
            <ul class="gbs-help">
              <li>Brightness, contrast and color strength of the output. To keep a change, save it to a preset slot.</li>
              <li>Reset returns all three to the defaults.</li>
            </ul>
            <div class="gbs-flex">
              <button
                gbs-message="T"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>brightness</div>
              </button>
              <button
                gbs-message="Z"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>brightness</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="M"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>contrast</div>
              </button>
              <button
                gbs-message="N"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>contrast</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="J"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>color</div>
              </button>
              <button
                gbs-message="I"
                gbs-message-type="user"
                gbs-click="repeat"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>color</div>
              </button>
            </div>
            <div class="gbs-flex">
              <button
                gbs-message="U"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">settings_backup_restore</div>
                <div>reset color</div>
              </button>
            </div>
          </fieldset>
        </section>

        <section name="preferences" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <div class="gbs-icon">tune</div>
              <div>Settings</div>
            </legend>
            <table class="gbs-preferences">
              <tr>
                <td>
                  Matched Presets
                  <ul class="gbs-help">
                    <!-- prettier-ignore -->
                    <li>If enabled, default to 1280x960 for NTSC 60 and 1280x1024 for PAL 50 (does not apply for 720p / 1080p presets).</li>
                  </ul>
                </td>
                <td
                  gbs-message="Z"
                  gbs-message-type="action"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="matched"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  Full Height
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>Some presets default to not using the entire vertical output resolution, leaving some lines black.</li>
                    <li>With Full Height enabled, these presets will instead scale to fill more of the screen height.</li>
                    <li>(This currently only affects 1920 x 1080)</li>
                  </ul>
                </td>
                <td
                  gbs-message="v"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="fullHeight"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  Low Res: Use Upscaling
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>Low Resolution VGA input: Pass-through or Upscale</li>
                    <li>Low resolution sources can be either passed on directly or get upscaled.</li>
                    <li>Upscaling may have some border / scaling issues, but is more compatible with displays.</li>
                    <li>Also, refresh rates other than 60Hz are not well supported yet.</li>
                    <li>"Low resolution" is currently set at below or equal to 640x480 (525 active lines).</li>
                  </ul>
                </td>
                <td
                  gbs-message="x"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="preferScalingRgbhv"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  Output RGBHV/Component
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>The default output mode is RGBHV, suitable for use with VGA cables or HDMI converters.</li>
                    <li>An experimental YPbPr mode can also be selected. Compatibility is still spotty.</li>
                  </ul>
                </td>
                <td
                  gbs-message="L"
                  gbs-message-type="action"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="wantOutputComponent"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  Output Frame Rate: Force PAL 50Hz to 60Hz
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>If your TV does not support 50Hz sources (displaying unknown format, no matter the preset), try this option.
                    </li>
                    <li>The frame rate will not be as smooth. Reboot required.</li>
                  </ul>
                </td>
                <td
                  gbs-message="0"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="palForce60"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  Disable External Clock Generator
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>By default the external clock generator is enabled when installed.</li>
                    <li>You can disable it if you have issues with other options, e.g  Force PAL 50Hz to 60Hz.
                    Reboot required.</li>
                  </ul>
                </td>
                <td
                  gbs-message="X"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="disableExternalClockGenerator"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  Status LED
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>When off, the blue LED never lights up.</li>
                  </ul>
                </td>
                <td
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="statusLed"
                  gbs-message="j"
                  gbs-message-type="user"
                  gbs-click="normal"
                >toggle_off</td>
              </tr>
              <tr>
                <td>
                  Persistent LED
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>Keeps the blue LED lit. When off, the LED goes dark after 5 seconds of stable signal.</li>
                  </ul>
                </td>
                <td
                  gbs-message="k"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="ledAutoOff"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td>
                  Signal loss delay
                  <ul class="gbs-help">
                    <li>How long to wait after the console goes off before the output shuts down. The screen is black meanwhile. Times are approximate.</li>
                  </ul>
                </td>
                <td>
                  <select class="gbs-select" gbs-delay>
                    <option value="0">1 s</option>
                    <option value="1">3 s</option>
                    <option value="2">5 s</option>
                    <option value="3">10 s</option>
                    <option value="4">40 s</option>
                  </select>
                </td>
              </tr>
              <tr>
                <td>
                  ADC calibration
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>Gbscontrol calibrates the ADC offsets on startup.</li>
                    <li>In case of color shift problems, try disabling this function.</li>
                  </ul>
                </td>
                <td
                  gbs-message="w"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="enableCalibrationADC"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td colspan="2" class="gbs-preferences__child">
                  Active FrameTime Lock
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>This option keeps the input and output timings aligned, fixing the horizontal tear line that can appear sometimes.</li>
                    <li>Two methods are available. Try switching methods if your display goes blank or shifts vertically.</li>
                  </ul>
                </td>
              </tr>
              <tr>
                <td class="gbs-padding__left-16">FrameTime Lock</td>
                <td
                  class="gbs-icon gbs-rocker"
                  gbs-message="5"
                  gbs-message-type="user"
                  gbs-click="normal"
                  gbs-toggle-switch="frameTimeLock"
                >
                  toggle_off
                </td>
              </tr>
              <tr gbs-lock-row>
                <td colspan="2" class="gbs-preferences__child">
                  Lock Method
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>VTotal + VSST changes the frame length and moves the vertical sync with it. VTotal changes the frame length only.</li>
                    <li>Not needed with the clock generator, so it is dimmed while the generator is in use.</li>
                  </ul>
                </td>
              </tr>
              <tr gbs-lock-row>
                <td class="gbs-padding__left-16">VTotal + VSST</td>
                <td class="gbs-icon gbs-rocker" gbs-lock="0">toggle_off</td>
              </tr>
              <tr gbs-lock-row>
                <td class="gbs-padding__left-16">VTotal</td>
                <td class="gbs-icon gbs-rocker" gbs-lock="1">toggle_off</td>
              </tr>
              <tr>
                <td colspan="2" class="gbs-preferences__child">
                  Deinterlace Method
                  <!-- prettier-ignore -->
                  <ul class="gbs-help">
                    <li>Gbscontrol detects interlaced content and automatically toggles deinterlacing.</li>
                    <li>Bob Method: essentially no deinterlacing, no added lag but flickers, can be combined with scanlines</li>
                    <li>Motion Adaptive: removes flicker and shows some artefacts in moving details</li>
                    <li>If possible, configure the source for progressive output. Otherwise, using Motion Adaptive is recommended.</li>
                  </ul>
                </td>
              </tr>
              <tr>
                <td class="gbs-padding__left-16">Motion Adaptive</td>
                <td
                  gbs-message="r"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="bob"
                >
                  toggle_off
                </td>
              </tr>
              <tr>
                <td class="gbs-padding__left-16">Bob</td>
                <td
                  gbs-message="q"
                  gbs-message-type="user"
                  gbs-click="normal"
                  class="gbs-icon gbs-rocker"
                  gbs-toggle-switch="motionAdaptive"
                >
                  toggle_off
                </td>
              </tr>
              <tr gbs-mono>
                <td>
                  Monochrome interface
                  <ul class="gbs-help">
                    <li>White instead of orange. Remembered by this browser only.</li>
                  </ul>
                </td>
                <td class="gbs-icon gbs-rocker">toggle_off</td>
              </tr>
            </table>
          </fieldset>
        </section>

        <section name="developer" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help">
              <svg class="gbs-wrench" viewBox="0 0 24 24">
            <path d="M22.7 19l-9.1-9.1c.9-2.3.4-5-1.5-6.9-2-2-5-2.400-7.4-1.3L9 6 6 9 1.6 4.7C.4 7.100.9 10.1 2.9 12.1c1.900 1.9 4.600 2.400 6.900 1.500l9.100 9.100c.4.400 1 .4 1.4 0l2.300-2.300c.5-.4.5-1.1.1-1.4z" />
          </svg>
              <div>Advanced Options</div>
            </legend>
            <div class="gbs-flex">
              <button gbs-state="console" class="gbs-button" gbs-output-toggle>
                <div class="gbs-icon">code</div>
                <div>Toggle Console</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>Toggle Console: shows or hides the log output.</li>
            </ul>
            <div class="gbs-flex">
              <button
                gbs-message="-"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_left</div>
                <div>MEM Left</div>
              </button>
              <button
                gbs-message="+"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_right</div>
                <div>MEM Right</div>
              </button>
              <button
                gbs-message="1"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_left</div>
                <div>HS Left</div>
              </button>
              <button
                gbs-message="0"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">keyboard_arrow_right</div>
                <div>HS Right</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>MEM Left / Right: moves the picture after scaling, inside the output frame.</li>
              <li>HS Left / Right: moves the sync pulse sent to the monitor, so the monitor places the whole frame differently.</li>
              <li>For everyday centering use Position in Picture Control, which moves the picture before scaling.</li>
            </ul>
            <div class="gbs-flex">
              <button
                gbs-message="e"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">list</div>
                <div>List Options</div>
              </button>
              <button gbs-state="print"
                gbs-message="i"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">info</div>
                <div>Print Info</div>
              </button>
              <button
                gbs-message=","
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">alarm</div>
                <div>Get Video Timings</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>List Options: prints stored files and settings to the console.</li>
              <li>Print Info: starts or stops the live status printout.</li>
              <li>Get Video Timings: prints the current output timings.</li>
            </ul>

            <div class="gbs-flex">
              <button
                gbs-message="F"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">add_a_photo</div>
                <div>Freeze Capture</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>Freeze Capture: freezes or unfreezes the picture.</li>
            </ul>

            <div class="gbs-flex">
              <button gbs-state="filter"
                gbs-message="F"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">wb_sunny</div>
                <div>ADC Filter</div>
              </button>
              <button
                gbs-message="l"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">memory</div>
                <div>Cycle SDRAM</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>ADC Filter: turns the input low-pass filter on or off.</li>
              <li>Cycle SDRAM: steps through memory clock speeds.</li>
            </ul>
            <div class="gbs-flex">
              <button gbs-state="debug"
                gbs-message="D"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">bug_report</div>
                <div>Debug View</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>Debug View: boosts brightness and sharpness to reveal noise and edges.</li>
            </ul>
            <div class="gbs-flex">
              <button
                gbs-message="a"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">add_circle_outline</div>
                <div>HTotal++</div>
              </button>
              <button
                gbs-message="A"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">remove_circle_outline</div>
                <div>HTotal--</div>
              </button>
              <button
                gbs-message="."
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">sync_problem</div>
                <div>Resync HTotal</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>HTotal++ / --: lengthens or shortens each output line by one step.</li>
              <li>Resync HTotal: recalculates the line length to match the source.</li>
            </ul>
            <div class="gbs-flex">
              <button
                gbs-message="n"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">calculate</div>
                <div>PLL divider++</div>
              </button>
              <button
                gbs-message="8"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">invert_colors</div>
                <div>Invert Sync</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>PLL divider++: raises the number of samples taken per input line.</li>
              <li>Invert Sync: flips the output sync polarity.</li>
            </ul>
            <div class="gbs-flex">
              <button gbs-state="watch"
                gbs-message="m"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">devices_other</div>
                <div>SyncWatcher</div>
              </button>

              <button
                gbs-message="l"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">settings_backup_restore</div>
                <div>SyncProcessor</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>SyncWatcher: turns automatic signal monitoring on or off.</li>
              <li>SyncProcessor: resets the sync processor.</li>
            </ul>
            <div class="gbs-flex">
              <button
                gbs-message="o"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">insights</div>
                <div>Oversampling</div>
              </button>
              <button
                gbs-message="S"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">settings_input_hdmi</div>
                <div>60/50Hz HDMI</div>
              </button>

              <button gbs-state="offset"
                gbs-message="E"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">bug_report</div>
                <div>IF Auto Offset</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>Oversampling: cycles input oversampling: 1x, 2x, 4x.</li>
              <li>60/50Hz HDMI: snaps the output to a whole-number frame rate.</li>
              <li>IF Auto Offset: turns automatic input offset on or off.</li>
            </ul>
            <div class="gbs-flex">
              <button
                gbs-message="z"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button"
              >
                <div class="gbs-icon">format_align_justify</div>
                <div>SOG Level--</div>
              </button>

              <button
                gbs-message="q"
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__secondary"
              >
                <div class="gbs-icon">model_training</div>
                <div>Reset Chip</div>
              </button>
            </div>
            <ul class="gbs-help">
              <li>SOG Level--: lowers the sync-on-green detection level.</li>
              <li>Reset Chip: resets the video chip's processing and memory.</li>
            </ul>
          </fieldset>
        </section>

        <section name="system" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <svg class="gbs-svg" viewBox="0 0 24 24"><path d="M6 6h12v12H6zM10 10h4v4h-4zM9 6V2.5M12 6V2.5M15 6V2.5M9 21.500V18M12 21.5V18M15 21.5V18M6 9H2.5M6 12H2.5M6 15H2.5M21.5 9H18M21.5 12H18M21.5 15H18" /></svg>
              <div>System</div>
            </legend>
            <div class="gbs-flex">
              <button
                gbs-message="c"
                gbs-info-ota
                gbs-message-type="action"
                gbs-click="normal"
                class="gbs-button gbs-button__control"
              >
                <svg class="gbs-ota" viewBox="-2 -2 28 28">
                  <path d="M9.77 3.69L10.28 1.14L13.72 1.14L14.23 3.69L16.30 4.55L18.47 3.10L20.90 5.53L19.45 7.70L20.31 9.77L22.86 10.28L22.86 13.72L20.31 14.23L19.45 16.30L20.90 18.47L18.47 20.90L16.30 19.45L14.23 20.31L13.72 22.86L10.28 22.86L9.77 20.31L7.70 19.45L5.53 20.90L3.10 18.47L4.55 16.30L3.69 14.23L1.14 13.72L1.14 10.28L3.69 9.77L4.55 7.70L3.10 5.53L5.53 3.10L7.70 4.55ZM12 7.5v8M8.8 12.5l3.2 3.2 3.2-3.2" />
                </svg>
                <div>OTA</div>
              </button>
              <button
                gbs-message="a"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__control"
              >
                <div class="gbs-icon">settings_backup_restore</div>
                <div>Restart</div>
              </button>
              <button
                gbs-message="1"
                gbs-message-type="user"
                gbs-click="normal"
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">settings_backup_restore offline_bolt</div>
                <div>Reset Defaults</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend gbs-fieldset__legend--help"">
              <div class="gbs-icon">sd_card</div>
              <div>Backup configurations</div>
            </legend>
            <!-- prettier-ignore -->
            <ul class="gbs-help">
              <li>Backup / Restore of configuration files</li>
              <li>Backup is valid for current device only</li>
              <!-- <li>Backup is valid between devices with the same hardware revision</li> -->
            </ul>
            <div class="gbs-flex">
              <button
                class="gbs-button gbs-button__control gbs-button__secondary gbs-backup-button"
              >
                <div class="gbs-icon">cloud_download</div>
                <div gbs-progress gbs-progress-backup>Backup</div>
              </button>
              <button
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">cloud_upload</div>
                <input type="file" class="gbs-backup-input" accept=".bin"/>
                <div gbs-progress gbs-progress-restore>Restore</div>
              </button>
            </div>
          </fieldset>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">wifi</div>
              <div>Wi-Fi</div>
            </legend>

            <div class="gbs-flex gbs-margin__bottom--16">
              <button class="gbs-button gbs-button__control" gbs-wifi-ap>
                <svg class="gbs-svg" viewBox="0 0 24 24"><path d="M11 12a1 1 0 1 0 2 0a1 1 0 1 0-2 0M8.500 8.500a5 5 0 0 0 0 7M15.500 8.500a5 5 0 0 1 0 7M5.600 5.600a9 9 0 0 0 0 12.800M18.400 5.600a9 9 0 0 1 0 12.800" /></svg>
                <div>Access Point</div>
              </button>
              <button class="gbs-button gbs-button__control" gbs-wifi-station>
                <svg class="gbs-svg" viewBox="0 0 24 24"><path d="M4 14h16a1 1 0 0 1 1 1v4a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1v-4a1 1 0 0 1 1-1zM7 17h.01M10.500 17h.01M16 14v-4M13 7.500a4.200 4.200 0 0 1 6 0M10.500 5a7.800 7.800 0 0 1 11 0" /></svg>
                <div gbs-wifi-station-ssid>Station</div>
              </button>
            </div>
            <fieldset class="gbs-fieldset" gbs-wifi-list hidden>
              <legend class="gbs-fieldset__legend">
                <div class="gbs-icon">router</div>
                <div>Select SSID</div>
              </legend>
              <table class="gbs-wifi__list"></table>
            </fieldset>
            <fieldset class="gbs-fieldset gsb-wifi__connect" hidden>
              <legend class="gbs-fieldset__legend">
                <div class="gbs-icon">login</div>
                <div>Connect to SSID</div>
              </legend>
              <div class="gbs-flex">
                <input
                  class="gbs-button gbs-wifi__input"
                  placeholder="SSID"
                  type="text"
                  readonly
                  gbs-input="ssid"
                />
              </div>
              <div class="gbs-flex">
                <input
                  class="gbs-button gbs-wifi__input"
                  placeholder="password"
                  type="password"
                  gbs-input="password"
                />
              </div>
              <div class="gbs-flex">
                <button
                  gbs-wifi-connect-button
                  class="gbs-button gbs-button__control gbs-button__secondary"
                >
                  <div class="gbs-icon">network_check</div>
                  <div>Connect</div>
                </button>
              </div>
            </fieldset>
          </fieldset>
          <fieldset class="gbs-fieldset gbs-info">
            <legend class="gbs-fieldset__legend">
              <svg class="gbs-svg" viewBox="0 0 24 24"><path d="M2 12h4l3-8 6 16 3-8h4" /></svg>
              <div>System Info</div>
            </legend>
            <dl>
              <dt>Firmware</dt><dd gbs-info="firmware">GBSC</dd>
              <dt>IP address</dt>
              <dd gbs-info="ip">-</dd>
              <dt>Microcontroller</dt><dd>ESP8266 (ESP-12E)</dd>
              <dt>Wi-Fi signal strength</dt><dd gbs-info="rssi">-</dd>
              <dt>Si5351 clock generator</dt><dd gbs-info="gen">-</dd>
              <dt>Memory</dt><dd gbs-info="heap">-</dd>
              <dt>Uptime</dt><dd gbs-info="up">-</dd>
            </dl>
          </fieldset>
        </section>
        <section name="prompt" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon" gbs-prompt-icon>keyboard</div>
              <div gbs-prompt-content>Prompt</div>
            </legend>
            <div class="gbs-flex gbs-margin__bottom--16" gbs-prompt-field>
              <input
                class="gbs-button"
                type="text"
                gbs-input="prompt-input"
                maxlength="25"
              />
            </div>
            <div class="gbs-flex">
              <button gbs-prompt-cancel class="gbs-button gbs-button__control">
                <div class="gbs-icon">close</div>
                <div>CANCEL</div>
              </button>
              <button
                gbs-prompt-ok
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">done</div>
                <div>OK</div>
              </button>
            </div>
          </fieldset>
        </section>
        <section name="alert" hidden>
          <fieldset class="gbs-fieldset">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">warning</div>
              <div>ALERT</div>
            </legend>
            <div
              class="gbs-flex gbs-padding__hor-16 gbs-modal__message"
              gbs-alert-content
            ></div>
            <div class="gbs-flex">
              <button class="gbs-button gbs-button__control" disabled></button>
              <button
                gbs-alert-ok
                class="gbs-button gbs-button__control gbs-button__secondary"
              >
                <div class="gbs-icon">done</div>
                <div>OK</div>
              </button>
            </div>
          </fieldset>
        </section>
        <div class="gbs-output">
          <fieldset class="gbs-fieldset gbs-fieldset-output">
            <legend class="gbs-fieldset__legend">
              <div class="gbs-icon">code</div>
              <div>Console</div>
            </legend>
            <div class="gbs-output__wrap">
              <button class="gbs-button gbs-output__clear" gbs-output-clear>
                Clear
              </button>
              <textarea
                id="outputTextArea"
                class="gbs-output__textarea"
              ></textarea>
            </div>
          </fieldset>
        </div>
      </div>
    </div>
    <div class="gbs-wifi-warning" id="websocketWarning">
      <strong>Controller connection lost</strong>
      <span>Waiting for GBS-Control device...</span>
    </div>
    <script>
      ${js}
    </script>
  </body>
</html>
