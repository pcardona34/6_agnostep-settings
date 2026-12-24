| app |

Environment loadModule:'AppKit'.

app := NSApplication sharedApplication.

app runAlertPanelWithTitle: 'Birthday or Feast'
                   message: 'Glinglin today'
             defaultButton: 'OK'
           alternateButton: nil
               otherButton: nil.

