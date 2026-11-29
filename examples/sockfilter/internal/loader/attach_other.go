//go:build !linux

package loader

import "errors"

// LoadAndAttach is unsupported off Linux, which alone has packet sockets.
func LoadAndAttach(string, string) (*Loaded, error) { return nil, errors.ErrUnsupported }
