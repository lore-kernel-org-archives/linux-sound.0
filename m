Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796790890;
	b=gIqCGWo9hEQZ54kNB4+A3/SoE91XTxOvUZ83TMwbhimAiyQQZVetatJhadU2rKae6+Ge
	 /y/7NmJRfO2uNtHm4RrdA4ZQ5XeuebBMJWIOztMWjuNPssZV7a6994z21eGx06Xa0Ck2d
	 sMk5fzWg7cvRFcTq/QsnnT6h2i6mdPZCSdaphvm4XVXMzma9sGS5z65Hw6KSOSg0ck+VT
	 GM+rqwa55PU6yetqBZdI/ux5DCAmyeQ1kDGlrepFozOpKB8EyXr1BXzt83udCzvsUv2+m
	 mU5DIEmGXjq0fHPtSybrG5eA1uPn7sV6w3TPB1djsAlj2gzNR0e6Os0iE7eNgSn8aeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=IdRiDl9fOkI3D9SKBV0lx7gO8QKZJ4wGwKkKjlmoYhk=;
	b=ObAf1V4x4eHqudaQ7ZP6pNued9YWbRLYYkdomLGMD5X/kwqb0u13OH/5Zk62X4TAWPvG
	 lBKW7gbp0WweoFNkleAdNst9K0lbUOztjxvpTINuAICSZwtcyoPjx6DpSLmhIhzPNYmtp
	 vO3RtpUuvrTTRG4KUoOVdxPdw20/7ArgvrbKrbeoAAAGeD+YhTAt3CGQbPFEymboImwbD
	 8eJHVwXUKMNyIFxVV+aVOfjpUdfO+KMhYVKs0Dvn8n73ZglSky4SrnuiTBZmJTYj8vtc5
	 2YA9zj1OeDB15UYQ+F+A0/PNWR1A1FvPLlA13dgGv4ZD9gCzYBsxIZXVEuQniwrOWcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=MWxUogXs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801E4606A339;
	Wed,  9 Dec 2026 04:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=MWxUogXs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796790890;
	b=HiiW5KWBmK4YV1s3TZxPMDB8Ms1Qu7+5LpWZQk1JLKwISQ/DEpny2SexNJgEhCH+yVkz
	 TcWXVVuxc0AW8EtCDWwOHjLU5CB8eKqtwYEcsz0/tCtXD9dQMzvu1wuXBaKuDTfzF5G5A
	 JMaM61+KlYTCfRuISePReILO2ux695x/k0uE7u+0t1pl5D3qlPCEsHfBxvT9ijalJjr4V
	 NICK8Skp4CKckGj7CAPlnMMHk0b22IWk9vzxSVg2G7dDBczBtmSWS9O09LsT3ybtkiib3
	 Pw2mFAOeiSm5Yf1X0dT0oPwpWOXEXoakmZ/evfiyQaAjLoLzvwLEyIa/cXX1+7w3ImQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796790890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=IdRiDl9fOkI3D9SKBV0lx7gO8QKZJ4wGwKkKjlmoYhk=;
	b=r5isbTbc2pDbCsy6g91VSBYfOdeQT63Y2bc1ArVIE4H0k16MZhHLmsWJOuHBRVWtgw4v
	 LS56JuwnZWIuU1XjX32a1222Hk8Foo42KJ2c49aLuEk1UbOLatqJPeJDfCLjsWjoupRfV
	 x57+GUDpdhABOXE005EoKkOXuwrTdE/yfXXyZU+mfKyrwfyLw+KcacAeVKuMMZKwAjj2p
	 hQOMO0R1dtat/dpOC8tuH9VOsZ3ZjnveYHwgio1qFrvecrHpoNIlFGmV80IwptpRwJNni
	 XXrKJW+A5kpb/ry6/kTw9VGtI47n17dINHam+jGZYOexp/heJT3HRG+uXDtyYuhRyBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C6D71F00A07;
	Wed,  9 Dec 2026 04:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796790890; bh=IdRiDl9fOkI3D9SKBV0lx7gO8QKZJ4wGwKkKjlmoYhk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MWxUogXsyyuPqMCIbx2DpdCXwxqf9dMDWBanuVdxMHuJuOBhlfle+mXXSalPtwWwO
	 g9RgdOGIeX5e4COU6bLlfJy4T3Uxt/p3wE6g2rmYuFhqJmxjIARsSDN6PSdTWGOW8R
	 WsfwQPSmHcl7uM7I2lfSlCCd/d6Gq+Bv4FN64Xeg=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 28F045170A;
	Wed,  9 Dec 2026 04:34:49 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Wed, 09 Dec 2026 12:34:47 +0800
Subject: [PATCH RFC 3/3] ALSA: docs: document the mixer_range USB audio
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
Message-Id: <20261209-sound-rfc-v1-3-da82e842da35@linux.dev>
References: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
In-Reply-To: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796790887; l=2739;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=mvOjL8y2BSOgJB7NRW6bncPASD/5nlQfBVLnMIQVT3E=;
 b=WYxHFJCdQjNwmXfx9a/5myBtBcuZeZzTMO2dzrZNAsjDdmlg8AJapmz8dy9DYiYrdDXZ04kYa
 qRGTuKqOCnMAlloOpYtfHuPuugk3TUCbMQI1Hc7/82lMgr6EUvmJyv8
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

Describe the rule format, control matching and USB volume units of the
mixer_range module parameter. Provide an example and explain how the
override interacts with the built-in range and minimum-mute quirks.

Assisted-by: Codex:gpt-6.2
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 Documentation/sound/alsa-configuration.rst | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 689eccf6a592..0dbc7f5f1d47 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2296,6 +2296,35 @@ skip_validation
     The option is used to ignore the validation errors with the hexdump
     of the unit descriptor instead of a driver probe error, so that we
     can check its details.
+mixer_range
+    Override the raw mixer volume range of a USB Audio Feature Unit.
+    This can be used for devices whose reported volume range includes
+    settings that mute the output instead of attenuating it.
+
+    The option accepts up to 32 comma-separated entries in the format
+    ``VID:PID:IFACE:UNIT:min=VALUE``.  The vendor and product IDs are
+    hexadecimal numbers; the AudioControl interface number, Feature Unit
+    ID and value are decimal numbers.  The IDs can be obtained from
+    ``/proc/asound/card*/usbmixer``.  The value is in USB Audio volume
+    units (1/256 dB), not ALSA mixer steps or percentages.
+
+    For example, ``mixer_range=3302:12c5:0:16:min=-14464`` sets the
+    minimum volume of Feature Unit 16 on AudioControl interface 0 of the
+    device 3302:12c5 to -56.5 dB.  It applies to the master and/or
+    per-channel volume controls of that unit, but not to other controls.
+
+    The last matching entry takes precedence over earlier entries and
+    built-in range quirks.  The requested minimum must be at least the
+    reported minimum, below both the reported and effective maximums,
+    and aligned with the mixer resolution.  An invalid minimum is ignored
+    with a warning.  Malformed entries are rejected when parsing the
+    module parameter.
+    Device-specific dB mappings and the minimum-mute quirk flags remain
+    in effect; if a minimum-mute flag applies, the overridden minimum
+    still represents mute, not the lowest audible volume.
+
+    This option can only be set when loading the module or with
+    ``snd_usb_audio.mixer_range=...`` on the kernel command line.
 quirk_flags
     The option provides a refined and flexible control for applying quirk
     flags.  It allows to specify the quirk flags for each device, and can

-- 
2.56.1


