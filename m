Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878475;
	b=P3TAs8tBpkQcrELVriQCiEEQQXScltXnAmghykckYKRATGMhysufKXcNlHRsCS8U5y/E
	 o5XXaJryluY6801JJamg6HJIw0NvfzZAYTT1HeJEeh0u7PIcqIa/NDH02InmUnDT3wXCL
	 GeXkGHWUQVLslr6zhVukE9lV/mbGCAvPaBG5D8jI+AnZ4qM1xLdisryiY+jQqUE+d0/ZD
	 5QHidMp8y46NXeGKFxjIo+gHFsCMNtvNSP78w/QFnXoleehR4QzVxpc1ZbUbj+djUvCvM
	 LzQBmvGBcqWAxlMp48uwe53LC0Zb3U1T54JLtsxX9s+SaDE9Z166FSr4gyduoHEyXxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878475;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=cEmCDLe1N5R06daRmoZetqhz/nSwVxat9w6SivDHdrc=;
	b=OziGkE2mblkBJGSZzB24wHOuSaNqTgiwqwtgMtDVg4ujR77wjy3+ygZs6mfgdNuylzI3
	 URFrrd/5x4fHDBxZlniiww9ZpHHjFSkqG/6dnx3VWu2Ub4Os9HkN2RtSKDiLE1jWUCQiK
	 2vPYKU8wyo1kd1S0uohQO652HpgkRyoa0UBnNrq7awgYrZ6zWGmUTSF5x2bvGnvLxsNKR
	 nCzVO0SX9W7b14Vv4ZICnehjMxcMBQ+uamqgTh6rjkJTwsnB8Q+nJ/znxS6V6/uBHzE7O
	 qHlWpGdrZe0utxbod1PLAtL16WzNzP/1WJe3MfWJaXdABbUhpC90qiZxzJt/rCEeUww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b="PN/GiGss";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE182606A325;
	Thu, 10 Dec 2026 04:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=PN/GiGss
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796878475;
	b=ej6YFBfxe+w8bCAp4btsWN8i/E9b2e71LkNXlubMJ+Jkm37qvtffOLwpuHAs7ds25+CA
	 QRRATNVA+2et02V1psOUJ2DJPeM2PGPtBODieidQ7wASi0NrSanrh349WZ941e+jA0eK/
	 9gCZ8SSXOl1xx/0DTmTqTg2guOjwrwFNXz6rBXtj7b4HcbG5W2hC4ub7YQkvKRVx3hx6n
	 FleFU2w/2mjSjvgmiP9Mil7BKZIf10qpO/+MFPEeqMVNb0GUeKwfBcYpwppFQWMFGW9rI
	 LkXenl4QJKNK/Ew7qG/QMMaYxFRARARVGItcJ4GPnKOff/XJth0y/sptMJET+V358aA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796878475;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=cEmCDLe1N5R06daRmoZetqhz/nSwVxat9w6SivDHdrc=;
	b=e9/VcAhSPxqaD4uRQCltIReZP6OXSXJE3EVse6mU47rzoEqSAech3MC+Wx/x0xySPYaD
	 GY6GMV1DEBWU/VlFacv27CMh7Z3YvkU8RejW5zuojuTN2c6XFeGCxwU+LR+XHEHRxeo3c
	 A17T1YoT9zkJNXsM0oYhWbfXgF/pLVuXJbBetVFbq2qk6S9TGlIRNIIZa/CGi1xMMqAfi
	 UYy5ZSCveeFsznYfucFjYn/lw7drQvIxypMwvMh1284hLB+xfawcY4ajC4p6I0PYb00lg
	 RH6F85XyWuGQPJVXbNYTj6rlBK5Iyy1tvbfK1XNibigNgUeF/JeUIYVXTnqqiWGSw0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8649F1F00936;
	Thu, 10 Dec 2026 04:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796878475; bh=cEmCDLe1N5R06daRmoZetqhz/nSwVxat9w6SivDHdrc=;
	h=From:Subject:Date:To:Cc;
	b=PN/GiGss6DmkxOUpmMQyTADKjkOx07VQq54BJEppPlFH95zbdSWzduvuVXC216ItX
	 +AkgPbThWwwFp1rapRQ4bckG75993Zfg5P1/B6Tl5w1hRTFnQ6KkOrmYdH5uEBY2bk
	 p8oAaOe8JTxwEilqqQxkfRgGQteq/bYONU74fpy8=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDFE151DAB;
	Thu, 10 Dec 2026 04:54:33 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Subject: [PATCH RFC v2 0/4] ALSA: usb-audio: allow user-defined mixer
 volume ranges
Date: Thu, 10 Dec 2026 12:54:21 +0800
Message-Id: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbU0ZqEFXJiYewK1hAe0gY0xrW
 tpgCHcXcOvy/by8P0EgzxTglE3gKXFgZxfAXQa6b+yDBJuFASUecpRHEVy0RvhOC4VYdVoWrSo
 lLP7bU8fj1rrD7XqB+jeG2D5JD2tl1XoOg/Of7THlm/wnnnIhhWkqpKpE0xTq/GIbx72hBPU8z
 1/SkRp4uQAAAA==
X-Change-ID: 20261209-sound-rfc-5228fc03b540
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Chris Chiu <chris.chiu@canonical.com>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796878472; l=4378;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=3F4QRBFOMpZmRN+K9X76fSZTAj9YwmA+++zLREMMEAQ=;
 b=Rkaw/Kn0BjmSeuf4eG/LnGEv2wrB+JS5l5l03Stj8o/D3kVg3IE3Sp5ibYlUu2W+UeyiwQEAw
 uHkrp+CHOQEDgAXVXbljT5VzGJDfFFkdqvNKrQaKMW9c3pDyEBS9Hi+
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

As discussed during the submission of the ECHO-A quirk [1], some USB
audio devices mute the output over part of their reported volume range.
A module parameter would allow affected users to test corrected ranges
without rebuilding the kernel or disabling hardware volume control
altogether.

This series proposes a read-only mixer_range string parameter accepting
a comma-separated list of entries in the following format:

    VID:PID:IFACE:UNIT:min=VALUE

For example:

    snd_usb_audio.mixer_range=3302:12c5:0:16:min=-14464

Matching by USB ID, AudioControl interface and Feature Unit ID avoids
depending on the device probe order or the generated ALSA control names.
The parameter is parsed when creating the mixer; malformed entries are
ignored with a warning. The first patch exposes the mixer resolution in
the usbmixer proc file to help users determine the correct values.

The static table replaces the fixed range corrections matched by USB
ID and control name. It uses glob_match() to retain both exact and
substring matching and supports setting the minimum, maximum and
resolution independently. The conditional UDA1321/N101 quirk remains
in volume_control_quirks(). The ESS Technology Asus USB DAC (0495:3042)
now uses a fixed minimum of -90 based on the -23040 reported in
commit 4020d1ccbe55; confirmation for other firmware would be welcome.

As an example of a rule obtained from a user report, the ECHO-A quirk
can match the exact interface and Feature Unit ID, with the legacy
name match retained as a fallback. Special quirks are applied first,
followed by the static table and then a valid user rule. User overrides
are limited to ordinary Feature Unit volumes with standard dB reporting
and a range available at probe; device-specific dB/TLV and minimum-mute
quirks are left unchanged.

Only the minimum user override is implemented for now. The key=value
syntax and the static range rule fields allow extending the option to
max and res without changing how the device and control are selected.

Feedback on whether this parameter format is sufficiently generic and
readable would be appreciated.

Codex (GPT-6.2) was used to draft the implementation and documentation,
prepare commit messages and the offline test harness, and revise the
implementation based on Sashiko's review and maintainer feedback.

[1] https://lore.kernel.org/all/20261208-sound-v1-1-07249d6ccc40@linux.dev/

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
Changes in v2:
- Hold the mixer mutex while dumping controls in procfs.
- Use a string module parameter and parse it when creating the mixer.
- Require four-digit VID and PID fields with optional 0x prefixes.
- Restrict the override to Feature Unit controls explicitly.
- Convert fixed range corrections into a static table using glob name
  patterns, leaving the conditional quirk in volume_control_quirks().
- Add ID-based range matching and show it with the ECHO-A quirk.
- Apply special quirks before the static table and user rules; limit
  user overrides to standard dB controls with ranges available at probe.
- Describe tool usage in the cover letter instead of using Assisted-by
  trailers.
- Link to v1: https://patch.msgid.link/20261209-sound-rfc-v1-0-da82e842da35@linux.dev

To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-doc@vger.kernel.org

---
Cryolitia PukNgae (4):
      ALSA: usb-audio: report mixer resolution in procfs
      ALSA: usb-audio: move fixed mixer range quirks into a table
      ALSA: usb-audio: allow overriding mixer volume minima
      ALSA: docs: document the mixer_range USB audio parameter

 Documentation/sound/alsa-configuration.rst |  32 ++
 sound/usb/Kconfig                          |   1 +
 sound/usb/mixer.c                          | 599 ++++++++++++++++++++++-------
 sound/usb/mixer.h                          |   6 +
 4 files changed, 498 insertions(+), 140 deletions(-)
---
base-commit: e5f6eae012fbc6139c1919eaa0451c12347597ee
change-id: 20261209-sound-rfc-5228fc03b540

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


