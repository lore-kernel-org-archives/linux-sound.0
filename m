Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797219457;
	b=gebzkiFC1LAej5OfQnz4fEXOtRlnai2ZoxBu/U1L990oKTbFv+M146mVQ320CWKjTxOB
	 IGwMUVyCECzcaye7az8IKFcd9SJVQuVTT+eSIfuT+yXQiWZctMgNtWRDENeAiJUtPeBdi
	 q6rfrButLun96AdGGgynh4dROWquDnxaETYxC4xe6VRXYrjXj/Y96p1v6ynMa6gGnVGlk
	 DWsMWezwdY4NHdv8T07WiNgIRwI9x4HRVWRH98bUWgkzsMJPdHhfjMd8igowv5zq5yABe
	 v2+h1GTp9I1Q/N2phyxJ7H324BsKbrCGtFm/JNoGM9NSxYQlLo79zpP1emIjIZ4exrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	b=IbW8Gt8TP5bO95l2R3Y52h/NbvU0YCTAobzuIOwdJpbDnsqrycc/+7VRHQyPBrqiUxHO
	 Ta3BVi/IhFWyD4rOSTLt8AyfU6uWJGownXGEVhr75i2gTQ7D9NZAdQqsdEQ2MGHCgSQrx
	 m2WB0RxXgMrsv9wTKrwpJtMigvUiJCNsEA+gBkCFpMxejsVVvxBx7GZAkHOpLC0PtRU9U
	 1T2PDA+DcEznYFHGyssttkBMuQxRxvDAbrULpBHC2Rn2VAfYiSL5KlRT61IrV8STnwbU6
	 S9XNInFJiZMwPq3hlQSNN1Xh5oLWHxl1nIIE7jM6QsJOUsuv0Yc0rauQ+iTeNR27NyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=ywPQy2FS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C53A606A31D;
	Mon, 14 Dec 2026 03:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=ywPQy2FS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797219456;
	b=0/LhH9LFYQ/Jsc+5B86AsSmgVGHqe//nllT6VLI57QFa85EA2JQjg+dfdJ9zjWD37te5
	 1brt2U5I/F2Aozj9i/6e12wt8aOsVHEVKr3q54S8HXlprW7EOhkGXgs3tZdX1/GDZTEeW
	 lbirTLVpPku/jsEVl8o7RftaQik3yZg0juVEWumXCELl+sza+WrqfRU2DD2W3tR1ZuMJB
	 K/47J+FV26/icg1UttQFbYooPN84g5+/QErC0ZHc9KM8eMaLi4gg8ms3Us+fMDNPdZP2F
	 IA+0IR8ZAvQzFqMrNOkhoXYnQg26HBZNr5h7S4WMAMdrPnSztF44RrtK5nDm1WiEnOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219456;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	b=bqq1PzaNWA8NOJK+sHnhbwijsJpW6LRUbhug/b9XCFGlxHQxrKDRY50OMZbSr52BWtwK
	 K7GqukGdzv/DsmEJ7o5t1E5OPgIYeWkK5sY61/wWEXn46xUpnKC/vgQvqco3WboE9hOtG
	 s8MrLvkobbSXnP4wUHsA3W82+0mFoBVCNasAEdr+sOD9MpomodV7VXsrF2ZxQMLZZ0AuK
	 PVCrU5qdckHr1Xh0l78GXtn5rvvV/PmtfNv0eZgux1/glxpgld8UR3LH7PQfgGXFLiYf9
	 DICvz8J2jKKCA1Dth0hu5YDcCNzKkkN9AZeDXhe34jUMOmC7YoBpD0daY0yfKrcjYCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 448361F01563;
	Mon, 14 Dec 2026 03:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797219456; bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ywPQy2FSPrUrFtHaYzfJDFkFiNg0o6jNFXd/zAxDUuYDy7RtmZs0BCNcpRtEkjX4X
	 ODnyBiGWRn4fm8/ZJ/PTG5gm5zeftLzYDIPV+E5cfOIRkHj6I7xleGNOJR48NvzFVz
	 tfZgbDDC5KUbM/hYG1gZ2I0AfIHxw0I3ZSl94cSY=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2662538F9;
	Mon, 14 Dec 2026 03:37:35 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Mon, 14 Dec 2026 11:37:31 +0800
Subject: [PATCH v4 1/4] ALSA: usb-audio: report mixer resolution in procfs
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
Message-Id: <20261214-sound-rfc-v4-1-80db4d88122d@linux.dev>
References: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
In-Reply-To: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Chris Chiu <chris.chiu@canonical.com>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 =?utf-8?q?=C3=89tienne_Robert?= <etiennerobert33@gmail.com>, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797219453; l=1539;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=CQJuw16YJ6JZd8IXvKcXD1x51GXMcRsMK91fYo58EBo=;
 b=qOItRvusRVdGLDu4B2W0As8VfI6VGk7pCEVKg+IG28hOdFb4UbJEVOpRq7qVFikTTf2tuPJ6S
 dqN9Sk0HWdYBfDTUi3PbKTHnHXTXgtoNeLwke0AAqXWos51cgfbfS6o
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


