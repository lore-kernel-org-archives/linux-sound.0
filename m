Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797731242;
	b=vcX17cxqLTxX9ZBUrkDFx0Dh2hG/CYuxVatsh7BEI253OfWhAQE3ZwhZEPbYzmOSSqAR
	 9loEAjmZYoCLZjs/9hpP4Su6NARgkIokIiAbcFiJ0Wstdow4i90UkDpn220vvMmLZIEi4
	 sjxsM/I41v3erQzAePWazIJj+byPIsDPlKUjWvOIGTU0jEwxHnUW+MrpAt7/7oNrnl9uW
	 iD1r5z3FY6bfHmbi2ACAJwlnwtSKt1kAzJ8fXZbNC9Eq88QST0JVOq5LtDdfxmnoNR9UR
	 znKu7S5hIjd0zWhauNW+FuX3Bmh3eG8zDEKet/e8s2zulnF1o648nCXczDgphLnQA6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731242;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7W0kOG6p3S0ftZasLOkTj13s8NWS6cuSHIEXfzhzw5Q=;
	b=Korg3lvVRbWzTkwrgX7XuHY8rcae5s8tEZSq346GRsqaFHszbkBzgV1xa449yK5IIjC4
	 8rj39MV/XA8QY5ZrGLQPk2q0K4kVcRofQAmxo+lQd1QvT6InViB+XogN9K2VnzANiQulM
	 4pIMAsApaYJ5VFVdTqwPORCUSWAuNbxezfSvUarlXHEvUFYICj1k70/CS4W+uAqE5o303
	 8RvSOm+hxyGnKHsefRAa7/7WTdEsnsvEqWCM6WQehAKr2hi9BE1uvmRd978RuTXa7W5m7
	 cBzIgKWRgM8OxMwPadFc6Q8SY5Sa+2cluaR1L6Vmoz1XLeGDFYw9CI5FQeM7EpUeynw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIKlqXV+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF78606A32F;
	Sun, 20 Dec 2026 01:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIKlqXV+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797731241;
	b=fBiwRPLDNMIEHxSuqW9yCaHgFeqmxlbwYFWeiI9h2hXaUjhKVw1beT6Y1zSoH2sKObPq
	 qz61x1MpneCZJbIS/QF2nqdNc16HOUI56Kp7AbHd24ry5ZlhVQl/FADMltUS3ZtniiJ4I
	 Oj5efW+bMPlbO3DT65nhh46IQtkt5FbNnrA3CHP/uz9pG5jcuasLsZClqFCYkHbMouY5Z
	 jbFt0pdaBV09DASpWAq6i5oO29hyTO7/DSlek54QEBzt+ZkvD/tj3NT4f2Hl+WQZ/n5w5
	 rjqlXDdDwQv9DC9pBXc2QiqjvozOdSTv+XDz3jnfywISwroR3/nSrsdl7REf6KY6Svg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797731241;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7W0kOG6p3S0ftZasLOkTj13s8NWS6cuSHIEXfzhzw5Q=;
	b=szc4pbhfg+lmgKuPEFQCgLIwvFaOQ6Omvi0ay6RoBe3VntK8DqemfysWg/ClK2xXM9FW
	 RfN/yGziQxOLV145t9YomRFEWYmlk5bG6TxjzNAciIm7hDYH19RDsezEAbO82SxEAIFwu
	 wNbkZ+urPo2UluG3kXzcJqfNnh/UYSs8qYrmsLHI65cMCiAHo9JuZ17gOKQ5BmxOL4L+G
	 XVxIIQU42KFvpvDtV6urZdGjkaxNjrvmef1R2uVDU80BqRnpXJVMRlwAtq5H3DWuzqUW+
	 5l4yP3IKhofhQ3tB2H9Slb71FMZsRUWZL0QkFwyglGagy8l50JTrqQeyvajgyrL4eKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D0DF1F000D9;
	Sun, 20 Dec 2026 01:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731241;
	bh=7W0kOG6p3S0ftZasLOkTj13s8NWS6cuSHIEXfzhzw5Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EIKlqXV+KBX2lv5xn+KXw+Ih8v08JP4SnlxMLSCnDQPUe0P8LZoNySJZIYElgywZD
	 klfIUwmt6FGPd4ro+cVX80N7D6u76o3uNjZYn2T2/9NJsTvmtmqu4vM8jRCG+NNNUc
	 lln2D+quw1/n3CDt2rSntxHle9duON/dfsFfdzVlyoMUsjkQ+qXzrU1qDQUQfKq8rR
	 PSID82AJYyesIaqCgEhUcede7HmCo0FJSsWgaboYzHh6fW6NFKE54rZgtDV+bkHIDJ
	 uVlgxYrNfa7MHtRzGif+9VWmDvevDQ83ljVRA1MSV5oGorNML/KiHSO/zVArHrrW9v
	 +xHy3OsX/a3qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92C5255A9B;
	Sun, 20 Dec 2026 01:47:20 +0000 (UTC)
From: Joshua Warren via B4 Relay <devnull+joshua.s.warren.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 19:47:20 -0600
Subject: [PATCH] ALSA: usb-audio: add a quirk for the Apple Studio Display
 USB microphone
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
Message-Id: <20261219-alsa-studio-display-mic-quirk-v1-1-6641beea0f7e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKczJ2sC/yXMOw7CMAwA0KtUnrFUB7UCroIYnMSAofQTNwhU9
 e4EGN/yFjBJKgaHaoEkTzUd+gLaVBCu3F8ENRaDq11LjvbInTHanKMOGNXGjt/40IBT1nRHT7u
 WXd00W/JQjjHJWV+//3j627K/SZi/KazrB80NBvOBAAAA
X-Change-ID: 20261219-alsa-studio-display-mic-quirk-b186a205531b
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joshua Warren <joshua.s.warren@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797731240; l=1863;
 i=joshua.s.warren@gmail.com; s=20261219; h=from:subject:message-id;
 bh=3hWk34Kbd+t1QMExqbDUYL5dJBaWoQKg7EGcbnVcD4A=;
 b=w4vuYHboXo5G0U7I+Pzw1ZJa739PgD08DygEPzzC0GkxLCFtLIhwvtVcnyNKlnc2+SaZL03oi
 VhK+GKLH8ZWDR9kkBH+yLZYlSobKkUUK23N8zk0WZjdMK1faN1HWZM4
X-Developer-Key: i=joshua.s.warren@gmail.com; a=ed25519;
 pk=gWXk6dgJENx57crDiv+dwLFKB9yZU9q6+oi/N54jOuo=
X-Endpoint-Received: by B4 Relay for joshua.s.warren@gmail.com/20261219
 with auth_id=1933
X-Original-From: Joshua Warren <joshua.s.warren@gmail.com>
Reply-To: joshua.s.warren@gmail.com
Content-Transfer-Encoding: 7bit

From: Joshua Warren <joshua.s.warren@gmail.com>

The Apple Studio Display USB microphone (05ac:1114, interface 3, S24_3LE
mono) stalls on the second ALSA capture open after the stream has been
suspended or paused by the desktop audio server: the capture opens
cleanly but delivers zero frames (hw_ptr stuck at 0, reads return only
the 44-byte WAV header) until the USB device is re-plugged. The device
keeps its previous alternate-setting state across the suspend cycle and
does not re-arm the capture endpoint on the next open.

Select the interface before the rest of the endpoint setup on every
open (QUIRK_FLAG_SET_IFACE_FIRST), and keep the device out of runtime
autosuspend (QUIRK_FLAG_DISABLE_AUTOSUSPEND) so the desktop idle pause
cannot put it into the state that loses the endpoint.

Selection is by the USB device ID, so the entry applies on any host the
display is attached to and to every function the device exposes.

Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457e7f..fe86085d1039 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2604,6 +2604,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x05a7, 0x1020, /* Bose Companion 5 */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
+	DEVICE_FLG(0x05ac, 0x1114, /* Apple Studio Display microphone */
+		   QUIRK_FLAG_SET_IFACE_FIRST | QUIRK_FLAG_DISABLE_AUTOSUSPEND),
 	DEVICE_FLG(0x05e1, 0x0408, /* Syntek STK1160 */
 		   QUIRK_FLAG_ALIGN_TRANSFER),
 	DEVICE_FLG(0x05e1, 0x0480, /* Hauppauge Woodbury */

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261219-alsa-studio-display-mic-quirk-b186a205531b

Best regards,
--  
Joshua Warren <joshua.s.warren@gmail.com>


