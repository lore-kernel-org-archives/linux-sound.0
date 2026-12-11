Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961167;
	b=z5YemavnrgK0o6MM04aQp2crtv0qUNp7du3MRAj9aa7UT+jQ7n1/FsQcIw3KG2VtRuqW
	 y/TgpwQ8EFMunCxTFcQc7BD4EGJIoIskMMd8aCSXKOpIHV2WMswz+6T4MF9Ba3P86c+gH
	 T0t/WZLJ1V5aXm5ZCNB6vbdRam4jgTd4X1qiVtEvlVd2ftJjbRSErFdJASRnAu1uk4WDp
	 pbOswrMW6gXgf9mwRa4Yr5Dp4jK71gT8KNJNaOQC9yQvs30DXIj0qUp0F/M78B9pxg0CK
	 ksaKPeXPvgSNB5b87IB/nMkwlQEOB9Y79qH4msDWUDn0YTCQ/txhDhZ2CdLpB5W4lwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961167;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	b=C5H6HdzU8xOBIIsUZybMN2WZ00m5Ve9VvD+7cmNh/7khJ2M11993H1TAgaOtkFbgaq4k
	 IHY0+q2ZBTOMelFwGUvaabQG20QOWgAS14kNa5fGb5cZuoz34twbrkR8Vc0c0815zBgIu
	 8OSo99FriiyaBiSbcKJNnq//JRCGNZVF3+zAV00Mu7uBwQvXAuKPVk/CJohFDMl91SO5p
	 eupZM7Z8DLIXr3Dz/H9WzkL8EqlUryDk01mPNxloMHmwbsGP6OCH7zEacG98vdI5VgUgo
	 t+jnQEhcGumrJDWmdTQ2OCB9sQ76dA13ANmyjR1zxlZjYmMS1p4K6KcPEh0skmeIXOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=lmTP9w21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12949606A339;
	Fri, 11 Dec 2026 03:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=lmTP9w21
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961166;
	b=cEXFzxBkXR1oqan3KG03Bisrp8GpdAOXE3m+fyFKMT8+YWlvRDKzphjcToe7gW4BirkA
	 paPdr9JohOy0FF0b5u2LTyJWJRXplzTABn0wl3iXOZg3o3KF7AoIUpixBpx/FydTS+YT+
	 zCiclKi58sOuRkTXHLIUe0fXEPNpFwVtMO4G7iG6VJLXzAYQiAQW69FKaFp15fwuufMpv
	 /lsdFxnEINm+K2VKuR/jyOYjX4QuGu39W+3+tOix9saXzLswcM/p+PyOSimbplDyDt9TZ
	 XLS6m3ns/Gs0YbbH4fZX2flVFx8qlcNUhJ6ut1Qjba20WkNEukLgFl8MOVAISaHZpKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961166;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	b=jU5b+rtIO7SP8xNyuINFHaS4JvPdli2cWqZUDL1Lhrj+5equmf2mK8U3Jf43pvGIVhuP
	 hZ324MHg33K48s9P/hQsTeMWnHAn8LSu7Klv/4mTpG2Fl4qFFKXCJt7WDw8yar63hCEJp
	 kYNf3xMPXMTq7F5sUUFZigkRg3ZtI+2qLiBBCqJOSBz6YV7i37M9OcjYAIv5vm94EjD0G
	 By0WdI34vB2ux+2306FZN97HYuo3rYq7mIxE13CZTELb04G0AdORUjigg/GLEsmgubvhZ
	 hJtVi1t/NZE8RL5i+GegwYXJeIUv3wB3Ju48eSiQZ5AOLN8reRBYb2eCbPtxDISuOBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 632A31F00A07;
	Fri, 11 Dec 2026 03:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796961166; bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lmTP9w21JjRebM54aBx14qzIVGgHdwdiXFDQRlzzffAatM70YUhvp7eBvqJgxQIre
	 fE+rfD99x90QW05jMziHZLH3n+7PVo1az9+NNIhVcpjhUsYg/Hqq+jUHcOYm0DHjlH
	 dQdYIF0RbaPF1Xx81pt4arMEZieEeM4PRTJTOpSg=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0E2D524A2;
	Fri, 11 Dec 2026 03:52:44 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Fri, 11 Dec 2026 11:52:45 +0800
Subject: [PATCH RFC v3 4/4] ALSA: docs: document the mixer_range USB audio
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
Message-Id: <20261211-sound-rfc-v3-4-1b82f044f69d@linux.dev>
References: <20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev>
In-Reply-To: <20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Chris Chiu <chris.chiu@canonical.com>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796961162; l=2848;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=HfSD7Sqglv64XXRFRlSPgGHmf76/qTnA6r/xM6C+NeY=;
 b=fT++fNYxxMm9Y76e1praOEOInup1ZNyaPInNwEvZs848aUaebxiFtelbb0puvTfT6d+EGM15k
 Iixia7FTYx8CAd3CdfBMjgAlyM40U9doCcMqugAHhJ+0R/8eEMA7WuT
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


