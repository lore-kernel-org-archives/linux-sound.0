Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006713;
	b=1iXpAquV4ywkLMzmS4+e9YZsVo3d0ESdTz7zEeEyyeqnid/D2iG4lW23kG4dNAj8iXCe
	 8psl13e9i57ut4RDn7Ku6f0c+Gf1J6mRTNh2rEA4cMFT+7S98dRVcyZtvUuO7wB1iRViA
	 2cCL5zmrIFmjCC68FN/CCc6wR+mmY7E+GOugihYA3pszFwUzzdZ40Q5gJjdgoHL1KSjyz
	 5oocvCBISM0Ql7w0imR9YhL2RCykQYtlpFITkF1GJbeuMpXT+kfu0WF3I60tVcSg7I4WX
	 pad9YKEugGqyIjmokW+4lNI6XGZWZI1rUZoydjdzMxlwMG+g5DE4ksQ4N1iVN6XuJnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006713;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OPaYLC+Go6eV91AKqD9oZWN4fWywFQsLqKJQHR7lZtE=;
	b=LQjjwGA+DSwEY9pPe1OecZWmkyfOhU0VDjCkiravaeahxnX0jvPfJPvWxwVBKaHRvWo5
	 t+bujEcROYjCppB3OvxdjzRnMhd2gtSRkZY/HlgwScz/r1y9j4VKDp9XmAFKfKvYNqGg9
	 nMub03Cs/INPNEuaCRt3fCnU2ARDI42Lzb4lxbjESQRBNxn5K8qLopvP28WilIQH8PfL6
	 MQzSoI7M8FuAeljH4yp16lL0+CGBqgXgRreIE8ypYCw1h/XFurj3JZQKhP1wWTM8q/eXT
	 YhtWIUrt/oemm2F2LsEv8WLUG0HPDuHQqFPNSL9j/8SaDhtch09Bm6MkfR7oo+aXCbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipkI8U9h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7D5606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 16:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipkI8U9h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797006713;
	b=aIEw727qk3aSGqlprXesNqMPUFhtrechNrlsi1jmHioASjKqUK4wEiObqgbLzfGJ7dRF
	 OYvH6jIWn+I403ruHxf7eQlmo52A4fYNJ1lPjXCkhqLShdXSNKX1eyJISDZMAUwq2/QPO
	 lsdxFGQx4xeAIYqcALdNqCAmsvHHR/FVssM6qYqSHFLEm9SPG0ZQZR2ahXJj23QwelnJg
	 etXpcS2Oy2bGJM0/BovkFMsQgP22OQAsZXqwmTmlfBG3csQhajr+2e/WKxZFfFnpfGHBV
	 lMXpHTtJjW02STai0SK35yfet592OBfGZVEqSEIX2jvDzjRJ4dEmNa1pPiOn9UzcS9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797006713;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OPaYLC+Go6eV91AKqD9oZWN4fWywFQsLqKJQHR7lZtE=;
	b=QgtSg5UFiYjg9ypr0wJEv7D3J2+XbG9O7pKJ6L3luJj336BD7+doBWHm2cly/nz7Ta3o
	 QonV1I18VJK8/sCIDMirK0QPyhAXRLjTgqBSckslifFGkyIelTmgs47m+QTOEq/+iYAjv
	 xE6QTpZw10ijSgz8pO4Ewa84pKjc1heT9+5w6L30e75tJy6zWHoalYjcM9QQKK9QRF1YT
	 G/FovbS5rfagOcfTqgNM+404tZ8DW80EkNCuXTqCEKFURtPWqIDnQqAUqY5M+IxnBc5mp
	 BaJXxc8oZpZ02J3WzpfZlBnKx+HGk2ICufnmGFoQwTRnC1AVORWgOYdxh9NjRj3fzag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A25DD1F01562;
	Fri, 11 Dec 2026 16:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006713;
	bh=OPaYLC+Go6eV91AKqD9oZWN4fWywFQsLqKJQHR7lZtE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ipkI8U9h1sZyHV/3fZa+6wGY6Vryz55OWutfmTX2eyw6K8mbiPT6rEQioJHnqjdrq
	 5KSKYZuyXbuFeFlXfXEvPVv/7diQs/B4eRnNOTHKCQGjkvjI+Ohycnhj3mJXQ68GKx
	 JsQ6bsKpww8En+6UPM1ZuDVh2GOx8bHN4uaRwvnDrB+mIWpJ3qSt99WUc4sJLxex2H
	 NvT6u89ClDJTCnS03Q0lytDv7WXYBaTHcNiIYDBzc5luuXai/YlsHDMglzW3BpgPsP
	 PiIQ4G13P8oZ11t3nyjm0FeEuHDFf4xOi1U3apLNuGAKc3AxfdBzG1Zpfq9vhapNmO
	 zrR5SOpt50fiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F03F528F1;
	Fri, 11 Dec 2026 16:31:52 +0000 (UTC)
From: Etienne Robert via B4 Relay <devnull+etiennerobert33.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 17:31:31 +0100
Subject: [PATCH] ALSA: usb-audio: Add fixed input gain range for Audient
 iD14 MkII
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
Message-Id: <20261211-id14-input-gain-v1-1-88049e593f6c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDWZVkm4ilhUDcaipFWRiLsrl
 m/x/wWBPFOAJrvA08GBV5cg8wzsbNxEgodkUKgqqbBOlFqw2+IuJsNOFKbUiKNBshpStXka+fy
 Obfc7xH4hu78buO8H2SwuenMAAAA=
X-Change-ID: 20261209-id14-input-gain-3a5400fa0ec4
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797006711; l=2869;
 i=etiennerobert33@gmail.com; s=20261211; h=from:subject:message-id;
 bh=7anRknPx+/SHi0qWBl5H2uWOQ8QkdFb0A6gW12zwXrc=;
 b=vapkGFqom09ZgUtL+bBmEuCNxzrxOKh1XY0A9vLsbLVrJCW0bcFmF9KfIUjKLedtCnjhio5tI
 iDjW9k55e6tBd5g+s8VyVGyu8JxdUhrRl21OySRSvM/sjbvuzVg9vM5
X-Developer-Key: i=etiennerobert33@gmail.com; a=ed25519;
 pk=jIhjlKrHtrU51cZvjkMkEkCn0hfL+dumguTcf653GOE=
X-Endpoint-Received: by B4 Relay for etiennerobert33@gmail.com/20261211
 with auth_id=1841
X-Original-From: Etienne Robert <etiennerobert33@gmail.com>
Reply-To: etiennerobert33@gmail.com
Content-Transfer-Encoding: 7bit

From: Etienne Robert <etiennerobert33@gmail.com>

The Audient iD14 MkII (2708:0008) declares a UAC2 Input Gain control on
feature unit 11 for its 10 input channels, but stalls every RANGE
request for it, whatever the channel or wLength. The driver then logs
"cannot get RANGE values for control 11 (id 11)" at probe and on
every later mixer access ("cannot get min/max values" on 6.18), and
leaves the control with the failsafe 0..1 range, which makes it
useless.

The control itself works: GET_CUR and SET_CUR are answered, the value
survives re-enumeration, and it applies a digital gain to the input.
Measured on the noise floor of an unused input, settings from -10 dB
to +12 dB change the level by the set amount within 0.5 dB; above
+12 dB the gain no longer tracks. Audient documents this as a digital
boost of up to +10 dB in its own software.

Add a quirk that supplies the range 0..+10 dB in 1 dB steps for this
control instead of querying the device.

Tested on 6.18.66 with an iD14 MkII: the error is gone, and setting the
control to 5 and 10 with amixer raises the input level by 5.1 and
10.1 dB. On for-next the change is only compile-tested.

The investigation, the raw USB measurements, the patch and this
changelog were produced with Claude Code (Claude Opus 5.5), driven and
reviewed by the submitter.

---
The iD14 MkI (2708:0002) may stall the same request; I only have a MkII
to test, so the quirk is limited to it.
---
 sound/usb/mixer.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 38227a0ff..570a36ca4 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -1409,6 +1409,26 @@ static void check_volume_control_res(struct usb_mixer_elem_info *cval,
 	}
 }
 
+/*
+ * Some devices stall the range query of a control that otherwise works.
+ * Returns true after filling in a known range for such a control.
+ */
+static bool get_fixed_range_quirk(struct usb_mixer_elem_info *cval)
+{
+	switch (cval->head.mixer->chip->usb_id) {
+	case USB_ID(0x2708, 0x0008): /* Audient iD14 MkII */
+		/* Digital input boost, documented as up to +10 dB */
+		if (cval->head.id == 11 && cval->control == UAC2_FU_INPUT_GAIN) {
+			cval->min = 0;
+			cval->max = 10 * 256;
+			cval->res = 256;
+			return true;
+		}
+		break;
+	}
+	return false;
+}
+
 /*
  * retrieve the minimum and maximum values for the specified control
  */
@@ -1436,6 +1456,9 @@ static int get_min_max_with_quirks(struct usb_mixer_elem_info *cval,
 				}
 		}
 
+		if (get_fixed_range_quirk(cval))
+			goto no_checks;
+
 		ret = get_ctl_range(cval, (cval->control << 8) | minchn);
 		if (ret < 0)
 			return ret;

---
base-commit: ad0d75422cd55b023025d1ab30000c152a1848ea
change-id: 20261209-id14-input-gain-3a5400fa0ec4

Best regards,
--  
Etienne Robert <etiennerobert33@gmail.com>


