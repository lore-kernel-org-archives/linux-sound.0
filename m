Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474938;
	b=FQvdDUSdHO+QmzSpUW2UQLNmuIOM09KJbAN7UisiY+FHiZkFxD9521ST6zrwbhzDDp+D
	 gQTHnxpCESm02qP070esVXwD5Hb14kAZzPRSPwI15TCdiOlywLsfaHevPSDHofNXaiZVh
	 nZWLvsDCv6F/S0Oi2iQs7crafL/PG29H08wUknjSYRUX31xoMfapNzWZ0tWZeu2HMEnTU
	 GyUD7jAvd0Qni9FeD6RIIiAuNbqbOzaQ2daxqVdPL4HES/KVtV7LSNSviugizK7xGQK+5
	 ndLuM2fN8F12upBau3HAWLpIFFEeP/d+HHTeURHyVvbbD0jIX/Rqk6OXVfAhsyF7+7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474938;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JsjoKMA80To1O8STLg7pf1AsC0y4x8grlCats804lfo=;
	b=P58glMahy+tfA2rCsNAbbaqWUe4vgtm7K6MLOmARUi2S1xmH7nQe9LpVqzLqTHTClsew
	 Kq5TKsofl+9H5xSlC6/Y/lhwV3aLUrQslPYTG0onYz1kaoL/Hg7mv6rovvkBhLJQGrcoP
	 uUMNzHaA/hWQ+oqJg+qm4IU9y53q9fsDDKj/QL7PNmhWPbSeOx/4HHQhL2dfwNO8l7F+z
	 2W+V1u8K3fdRsdPcmBipZesVuDTpHVhi54wC5BnQNGEagKQjW0TmfXMz7dfZWiJ9NoKOC
	 ZMZ+MUnY2BtU0aWlyIPUM015Hqv2f9VyvUve1L0EKUHkjre6kAjQ55voymnvsZdn1Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl6IcX5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A8F606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 02:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl6IcX5e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797474937;
	b=f0Otd/M2+EmFYY+tEGwcVOmMCgBjzXTizcBO/EcdxfZO1q6Ju+A7GWWXlF9VEq/RrGKB
	 I5SW3z4b/wydpgdSFhrzFSooNifgUGHmFTXz5/HFRSErP4Fw3DYnis6AbUS+kOuMYO0or
	 lZpggtPUNM0VE4vKRsnhG6UZkI2V5dhbQE0hBjwdGQ61wUX7M8LVhozrq7Z2dOHUcB+l3
	 RxZT7T6uvQBcNisr85IMm1qBcHLMG8Yuz66kkOiq+VKuc0AwKt9CvbGIg+GgY8BlJkt54
	 z0TFlz/LDiunWFjob6U+1UXsGPvcWg2EsSqNS6dc1heClzQfAZbCVpFRSeGt+shIKdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797474937;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JsjoKMA80To1O8STLg7pf1AsC0y4x8grlCats804lfo=;
	b=iYCTW58YQy9OaDD3ZVGyFKKjMMsdiCRe8dNCFPdcReV4cz2yajOXsN1FlF1MWFPiVRrx
	 K1o7zT0m1PikqnVo1lJBUftwjPieLHQBs6l+xZUe0Kx6fgYAflKZ/RYiQKIdXsgL4qAMt
	 Qn6tJGlA6JpB4M7EbzAlPKWBwdasZky/hlaXtjfqHbrHIpwxoKzqnEcSUHAivwTk3xSDA
	 iNaFzle5lnE4srkaquP9YpzB/9s++hO4s/qH/i4Eh6DRKUsyWdMB0nVGqsrZv4f9s0KvJ
	 27kkCMDE/P5mlVRgiCIHRdJAR3MU9t4MTUMssPRxYZFHHmTxhOsu47wgFi5Ss/pcchA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CA951F00936;
	Thu, 17 Dec 2026 02:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474937;
	bh=JsjoKMA80To1O8STLg7pf1AsC0y4x8grlCats804lfo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dl6IcX5eMgqzGp6CImTEHaTrCDxGdWM5YqoPnnpcfA5x1pRV4NYr8v0P6GbYAQXgI
	 f/+QbUVYwTOpmvuPs3fxD9JRkI+6WH7MgoDnI1MloFdHoDtlaT3am3YUf8M/oEo1Ze
	 DJ5mzRW1wSSAraiA2NJZVQ7awdHvZOjj6soG/v94/s5nR0n5NKYpnzJbbQaYkFNrQs
	 38xLtLgnYz+BLCg5CCNKCG8VCVm50w+hauhWTdOWvBZAg3r//L8xOHJrSFJkrdzU3o
	 CsqIyf5N63c8pu7e/WSA4vaxh3UwSoybNGfrp+tmPoHRTmOCbwCigFHMp4s+rQ5cHW
	 rcXD1s/DSFTbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE2F6549FF;
	Thu, 17 Dec 2026 02:35:36 +0000 (UTC)
From: =?utf-8?q?Petr_Mr=C3=A1zek_via_B4_Relay?= <devnull+peterix.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 03:35:27 +0100
Subject: [PATCH] ALSA: usb-audio: Add skip_iface_setup quirk for Steinberg
 UR44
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
Message-Id: <20261217-ur44-skip-iface-setup-v1-1-a7c71b9972c8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQjKmKVyld2HSio2BDxpSCe
 PemdvkW/++gnIQV+mqHxG9Rea0F9lKBn4Z1ZJRnMZChxpJtMSfnUBeJKGHwjMpbjlib7lpTcKY
 NBKWNiYN8zu/t/rfmx8x++83gOL5uwVwleQAAAA==
X-Change-ID: 20261217-ur44-skip-iface-setup-308532f407f2
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, 
 =?utf-8?q?Petr_Mr=C3=A1zek?= <peterix@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797474936; l=1370;
 i=peterix@gmail.com; s=20261217; h=from:subject:message-id;
 bh=LxUOWRA1F/uTQO+f2hCRUKxqfYe5qix5X64DlkbuiUk=;
 b=J1ftYD25ig3gPb3+8z9tYWBR5Vf+xcqrjRjybQ1gmYVU9trllK52wq/vskRjCFR/WaYDwhovA
 OJI6fH3J8c+Ca+tQLqyM24jDdvkoOfzHp90KZRmMy19haDVswKqzrDf
X-Developer-Key: i=peterix@gmail.com; a=ed25519;
 pk=nRUOushjCpAXXE75SNKNYvp9AEEWNVMEz8qDyfNbi0U=
X-Endpoint-Received: by B4 Relay for peterix@gmail.com/20261217 with
 auth_id=1904
X-Original-From: =?utf-8?q?Petr_Mr=C3=A1zek?= <peterix@gmail.com>
Reply-To: peterix@gmail.com
Content-Transfer-Encoding: 8bit

From: Petr Mrázek <peterix@gmail.com>

During probe, __snd_usb_parse_audio_interface() initializes
altsetting 3 at 192 kHz. The UR44 firmware disables and resets
DSP effects whenever the sample rate exceeds 96 kHz.

Adding QUIRK_FLAG_SKIP_IFACE_SETUP avoids the probe-time
192 kHz switch and preserves DSP effects, while playback
and capture initialize normally at stream-open time.

The device is only affected in its non-CC mode (0499:150e)
In CC-mode (0499:1704), the issue is not there.

Signed-off-by: Petr Mrázek <peterix@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index af0b18897..c6dbe5457 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2576,6 +2576,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x0499, 0x1509, /* Steinberg UR22 */
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
+	DEVICE_FLG(0x0499, 0x150e, /* Steinberg UR44 */
+		   QUIRK_FLAG_SKIP_IFACE_SETUP),
 	DEVICE_FLG(0x0499, 0x1516, /* Yamaha ZG02 */
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x0499, 0x1764, /* Yamaha MODX M, 5 stereo, MIDI 2.0 */

---
base-commit: 5147b49e583a1bf9e37ced3b9f97d51a9b5c4282
change-id: 20261217-ur44-skip-iface-setup-308532f407f2

Best regards,
--  
Petr Mrázek <peterix@gmail.com>


