Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961165;
	b=02KEHotr24xj+fDaFnCpcV9gMvJo+M+fhi1QQSXS21znco/6igF7s+YdobQYrJKkskKA
	 fJOzM3fT8IlwR9q1omkaq13jIK6ia0f1SrDZgnAD0hQDAGlnrLlWO7cqJNY2CIIlkN38I
	 SdLcBU794xr0qc5fVKObt6g4CBKQRGJIxjR9aTSFmWpkEn/BCtTKqZLzjX5cuoumDfuId
	 1JbG72Kwi7h8xRk19F0upIs8d9OVK1F1czNPGTDPNhR1lKY274SZJBzsJbnl5NVzrPXl2
	 +WuLj3IwexzraWrqdbVQzusc3QMJt0ulaQTRvxzfVzS1hQHB647Jc6yWHrdnQgjiieQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961165;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	b=3uCHV9a6o8oceWpNq9dzwYJoEE6zrjxVizr+FNaTOS02S/k34e/hlwZABOXxbo0toFdS
	 y29f8Setdgr4enm+eX0cN91TlgPnTmIK2I61riCdA4tM5SrhdUtYbPd6IjJaYDAriz3MC
	 ZKXJcD18OvyHIcUXg1R82u+ucGz7ixqNLZLZLSEnOaxrDFI0N3QEWNY6Sebx2We2huCwL
	 eNBnAQSgltRW9IJor4JU3th5VaSXIm9CDPRR1rkv2SrJBLoN6o1oRZEAFBMKHLUkW7/Fn
	 gZQz9JWrs5gej68ntAMfHtbnepGDNNN0jwWnESIoABYDDlRJMnVSPSskiPyTGMLsI+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=ccsPkH6m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C021F606A31A;
	Fri, 11 Dec 2026 03:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=ccsPkH6m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961165;
	b=oz71vW4MfswU6+1o6Hj5PydybIGRpQt23XTDXQ01aUmNR9E0biS1ZzPJ4qfLxpRju86h
	 +oUp8QP2GVXyJXYZHANoGkui0zB251LNJgmiax2xusKlcgZInP33PzpBectu9xNQw1Gzg
	 Aeg+OEH5h1fQW7J/qXTj93vdtfVEwtaZeOeDameL3iujUq2jkftHZ1tL9XBB4Rd4D/a2D
	 5YFdamfh+EJB+FmwuXU05OuLVEFc8+77Bio9KGRj33JOckx8SonT65CNU2g93YZ8on/OQ
	 g9ANzIZ5SXhI3teL1U3ZWAKZkd+U2V4j+wZHUdX8xVF24d8ws8ge59ERw95DeCTH2dQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961165;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	b=K2OnsIDnrjhkxEwOS+Mt2MxTg1Hr1AmwOvvn88lZvLOSn+VKekk3gLaVpX8CtIJCMa8N
	 egZXJLxmJhKNo9AImojZY0rwxdHTJFtEX1DOT0B4GcZD6bvJSOYPo01/w88qEcU/IkuI7
	 QtaMEqqCM+JC8oScxIZbkUTmICllDMSzbzHMdy1BLqrb8EEKN50QKIGfv/tnZkLXCIKDX
	 TXizA/BwBdsHTbCVkFH3v7eNpR8FM+bGg1/FbIAkl0qfMpFpdqKwK3UKjM6p/3GfclIDo
	 FfBFMry/oZi9SciS93TEvbqQDKHVAkx6dXpamOLbSA5XvMlYyt276xZHS8YVufiu+tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C358D1F0092B;
	Fri, 11 Dec 2026 03:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796961165; bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ccsPkH6mGQCQ9OdvPyAeCK2+ms5kfXvbXXVxcIYowVr84zk05vS7e7uiZJrm406bh
	 QZjUSHuJdz/GThkX5GSkzqCw6J83kyZTkGCP7dG8lTQYkwBk4mOspWOAZwKmvwmlsK
	 dbVu+g5/0w4MzRj5TTDMmdf/K044LwX0U1RUYDgE=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C14852496;
	Fri, 11 Dec 2026 03:52:44 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Fri, 11 Dec 2026 11:52:42 +0800
Subject: [PATCH RFC v3 1/4] ALSA: usb-audio: report mixer resolution in
 procfs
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
Message-Id: <20261211-sound-rfc-v3-1-1b82f044f69d@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796961162; l=1539;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=CQJuw16YJ6JZd8IXvKcXD1x51GXMcRsMK91fYo58EBo=;
 b=b8u1AEvdcCy/Wi39P8lIu7mI5Q0ujbPuXAORCZb1FTWFNeSusePDXjGMa3IPBfSf2qBNmCLgF
 7niHGyV0jnPBtLjdTtNblIIiIAsyeawoLptAYvlELul0gab7JpwlZsG
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

The usbmixer proc file reports the minimum and maximum values of each
mixer control, but not its resolution. This makes it difficult to work
out which raw USB volume value corresponds to a given ALSA mixer step.

Include the resolution in the range dump to help diagnose devices with
broken mixer volume ranges. Hold the mixer mutex while dumping the
control so that the range is consistent with lazy initialization.

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 sound/usb/mixer.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index bc1bdd5c43f5..cbc91746c619 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -3727,12 +3727,17 @@ static void snd_usb_mixer_dump_cval(struct snd_info_buffer *buffer,
 		[USB_MIXER_U32] = "U32",
 		[USB_MIXER_BESPOKEN] = "BESPOKEN",
 	};
+
+	guard(mutex)(&list->mixer->lock);
+
 	snd_iprintf(buffer, "    Info: id=%i, control=%i, cmask=0x%llx, "
 			    "channels=%i, type=\"%s\"\n", cval->head.id,
 			    cval->control, cval->cmask, cval->channels,
 			    val_types[cval->val_type]);
-	snd_iprintf(buffer, "    Volume: min=%i, max=%i, dBmin=%i, dBmax=%i\n",
-			    cval->min, cval->max, cval->dBmin, cval->dBmax);
+	snd_iprintf(buffer,
+		    "    Volume: min=%i, max=%i, dBmin=%i, dBmax=%i, res=%i\n",
+			    cval->min, cval->max, cval->dBmin, cval->dBmax,
+			    cval->res);
 }
 
 static void snd_usb_mixer_proc_read(struct snd_info_entry *entry,

-- 
2.56.1


