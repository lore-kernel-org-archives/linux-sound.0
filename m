Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878476;
	b=S/emAgngAxQKdvrhnHmG3Y7FdpO+NkUJMYaBvwXMNduuUlg8tyvSqI1SEWf09EkECL72
	 TKGfaQz2nbZME2IR+yKVz3ARIH0pICJ/QgVqflKoDYmzUxfdnhllZQia/yHq2/EcMONEo
	 ZIErs6PkbdsbCkQZ08lfA49qMHj+RFUjHS9exgdcewMkJns50uWa6ff+p+S7xoBQXxSwK
	 TkJ+oZh6MImyrVOLflWPgIDQD9qCL2SmzEy649vSC8HydUP7ekgVOUzitk1ytLGakodOg
	 Y/8jDxYlNbWsG/4lUeEZmJtKp8gOT0rsrUK4BLd+0mVzTvN/eScIG0pEoz1ZrRHLufA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878476;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	b=pMVXIDzOiNSOLKFLFEo34kHVNw82h9s0/0cQVHEpwYgRzJ45iN1IAq+/3jXOENV+BYa/
	 XsOENwWibaL7J/hh8TpdAdQqGXgxeIB125YLEcPtUXRrQ0ZC/FHcJO7NGII3Fmv5LA2hC
	 cDfynYFCswAlBqRcD3PGTeVlfTbp2OmV9T9hQdVCoxCKYELtf1Gyu8OyYhPv5IhgHC3Yk
	 qE8wMl7bkc1EQPRQFWgX9Vo2PDQ+pL++AaNXAdZ6Mip9SG+i0mKrLdSOdYXKxlVyl8FE/
	 nKU3nHSeZ5wTgybArNq8dfEvJY9Yehba4zzbnZ60p0l0U6e08CdTw7yk5px5Jrph+yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=tmLF9Ty8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6467D606A31D;
	Thu, 10 Dec 2026 04:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=tmLF9Ty8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796878476;
	b=u/DPisvIiaz9hHYhNVUNQv5uGJj4hopfTBGA3ComUj+749SxN1XS2LZiBsPTD0E+PAkI
	 ANmZ1bp00WjuSs66shCrTYIb78L99LLj4oceYK8tA+yulvKOHcGBM96MOpzikXfEEe9Q+
	 zovbBrTpv/7HHx5OrRHZDF/srvgJ9lBdhL+NqTCXNikf3m/cxh8yxSC41+X0Z9KyHUWzf
	 liZy3MjQtOYHE143k4PXiXiwd2bs8rsl0JZKRTmjZZKR8F9L3fc+nANvEQhAlI4tZ3pdv
	 qSvVaZxJu9ykz1qai6VF/n4nIEGz1eg5hUSq9IjxvgOV+gLm7qCHGSJE2l4E5oFAWkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796878476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	b=h2ZWJZMqS0IQPUXkmgXxWwww3V2q9de3MoSLZzAPsfNkXMmgtRc7KE2CLgFsIy+rAzvu
	 Yp0YtaS3amp8+BXt4uagZSS7Y4LIediaSsyLpmGYY+yVreyQpXqRgF0pOj8N+8YOTmpJR
	 eBoeSym7VbuGIRuhQLl422lbXlpPnOt7XAMgsycxZfUh7bDUwJXRg8TvFAO5hwkWENLbs
	 L8Fm7Lxw8SFdTytZr35zy1Vr00Q0rUwfa1zhxbymJKJqrpyo9XkXwCIJK4n8GqFtHmI31
	 YDFFN9N0zyt7sEnmKUwnB2bt01Ua/Opixpjk8Pk1iH8eUStdf2MPSLgfsMeBhCfKSlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 536CF1F00A07;
	Thu, 10 Dec 2026 04:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796878476; bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=tmLF9Ty8xumvItt6jbjtSABQZe3+ET51XidN+p62v5r92d6/itpLVYDT5wDZmgn87
	 2C1xCypng1zIFhUsaMl8b10w7W7TCLop8gsOm0s4jwkStfVT01QYBcxFnVnxJi2VDd
	 VE/8goyrm/KQxZVEqR0EgS7agE3z+e6d0Tp6U5O8=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEA8751DB7;
	Thu, 10 Dec 2026 04:54:34 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Thu, 10 Dec 2026 12:54:25 +0800
Subject: [PATCH RFC v2 4/4] ALSA: docs: document the mixer_range USB audio
 parameter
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
Message-Id: <20261210-sound-rfc-v2-4-945612822bbf@linux.dev>
References: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
In-Reply-To: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Chris Chiu <chris.chiu@canonical.com>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796878472; l=2848;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=HfSD7Sqglv64XXRFRlSPgGHmf76/qTnA6r/xM6C+NeY=;
 b=WQDFXB5LJ4oTXmwthcitfHV0WJiOYtML4oLMDjvf6WrvLjaP/YnXZrQj4fCYhh4jDrpHY9x3e
 g+ZqWun6lVTBhxo1c0kXLk3pgCpfpMN2rt/8m41ztGKZGqS6OdNfpKl
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

Describe the rule format, control matching and USB volume units of the
mixer_range module parameter. Provide an example and explain how the
override interacts with the built-in range and minimum-mute quirks.

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 Documentation/sound/alsa-configuration.rst | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 689eccf6a592..c6bb702a5c4d 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2296,6 +2296,38 @@ skip_validation
     The option is used to ignore the validation errors with the hexdump
     of the unit descriptor instead of a driver probe error, so that we
     can check its details.
+mixer_range
+    Override the raw mixer volume range of a USB Audio Feature Unit.
+    This can be used for devices whose reported volume range includes
+    settings that mute the output instead of attenuating it.
+
+    The option accepts a comma-separated list of entries in the format
+    ``VID:PID:IFACE:UNIT:min=VALUE``.  The vendor and product IDs are
+    four-digit hexadecimal numbers with an optional ``0x`` or ``0X`` prefix;
+    the AudioControl interface number, Feature Unit ID and value are decimal
+    numbers.  The IDs can be obtained from ``/proc/asound/card*/usbmixer``.
+    The value is in USB Audio volume units (1/256 dB), not ALSA mixer steps
+    or percentages.
+
+    For example, ``mixer_range=3302:12c5:0:16:min=-14464`` sets the
+    minimum volume of Feature Unit 16 on AudioControl interface 0 of the
+    device 3302:12c5 to -56.5 dB.  It applies to the master and/or
+    per-channel volume controls of that unit, but not to other controls.
+
+    Overrides are applied after the built-in quirks.  The last matching
+    minimum override takes precedence over earlier entries.  The requested
+    minimum must be at least the reported minimum, below both the reported
+    and effective maximums, and aligned with the mixer resolution.
+    An invalid minimum is ignored with a warning.  Malformed entries are
+    ignored with a warning when the mixer is created.
+
+    Overrides are only supported for ordinary volume controls with
+    standard dB reporting and a range read during device initialization.
+    Controls with device-specific dB mappings or minimum-mute quirks
+    are left unchanged.
+
+    This option can only be set when loading the module or with
+    ``snd_usb_audio.mixer_range=...`` on the kernel command line.
 quirk_flags
     The option provides a refined and flexible control for applying quirk
     flags.  It allows to specify the quirk flags for each device, and can

-- 
2.56.1


