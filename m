Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007955;
	b=U5KQfINXMaKly2dbRVgHdURZLVprs2M0HZ0DEdknaZ8toQaauAkoY1pYcBlnDxTbXLJO
	 vYv0MQHU7xCO1YJ8Z/ygsmoFNeiDpKZkonnAjtRmjGhFdg9R8R9TdTXt5yhfnKZ77XBQj
	 5txhNOY+delh2d/4XuzhhK+vNXCpu1zqHGzHC/7XHQvxcU+fVjgrr479+scfokRCgM05c
	 Ve7Oyy+soN0A0DEerpE21VzF20WxB551Q6z0vLsNZ5mIAM52bHJaFjKVR25JkpqTd0tC6
	 FL6uvC7vXBsDWAANmbTEO2Yl/QaiUP0i2Wt8+KdOo6oiop0yKpeQWwrRC14CLSTdgIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007955;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oAavqkyKKMcHosd7eUPHdqxL/uLbI6GWW+IxZN+3OYY=;
	b=1kcVf2C4wQHVgrQ7akOt9EMPbkfsMG8U+jGudbLsmGx0b9vMCHK1hc8uFYkHEOuKFpB4
	 Hujjir3p2ucMuS/3crWhUUGW0Oqf1q+FUrxhHP2EbftJOfavA9MzIJ04BmmASRg3nuRUQ
	 vOLOh3QosERrnq18eSV0oxDcrTpWvUEV9HFMH6QQfjnE9y8R4OzFwzLYaozgvKxgTmzIX
	 7bS6S39sdNLpM+mCiuKheOp59PwQaguAT1K9KndTwrdrEKgd1wSukKdsWruHa10sqTunp
	 QdfQ960DJ1NcDh2DFJ2yLh8wnJ+ypvigUoWSBWrS/yX61tt83u2TmK8fLO5DVsm6LQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4J+3jbu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F19606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 16:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4J+3jbu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797007955;
	b=ZLeRQL1M8ygkgQcj8cJVHWczQ70XVyYK09lbyOAy6yb/dXol8OSpxm4q056V7fcYsqxX
	 4p/oUwqv4RDFal4oSKSwU1B1a46VQLGrDOtFjA8Q0KkYYThVzVbROOAacSzb5GovfggjF
	 /eTcqTEeqcDmzOqaoHjfV/KG4g+eA3Dy47DaoHidHNpApR4FogmyCHQTok0Ke4bcBQLju
	 OQ1YICzzfGHMl/h0P8z6I9lNXIlfueo6+kqp/elnoBUWTPuAl8akK0sXRc6NK1BrVQ3vR
	 EzfdyyK5damUpB6M7zj/R9Qu+z9Xe9QTIsJy+HXohxI75qtcUnGPaNI+qKBXTeTXtYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797007955;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oAavqkyKKMcHosd7eUPHdqxL/uLbI6GWW+IxZN+3OYY=;
	b=Yeh3NTpRnmtDJzGpn4Aph29G3XsyDP/dtzTf4vyY395bnI9Ku/DnTMD/tJVtswJgimk6
	 c/lZpSedjSDKo+XavLkjnSesgKsoxJ0uGBwziSFBYbiuo2JPyzAiKdjcQ56Ihh4X+9eps
	 PSNO02AWKSVZJttralFA2OUXq/Pos80vYi0jOdt7vRUByJwGpEujNgasojP1wslnF5Z80
	 RJE9L46Eju+YW8boJM6yGa9c7ueZ7bL+/TlzU4qCN03IJDNM7LX3Yngj3JQBfTcM0K36z
	 1+Xr8QCRKblNqRgujMoZtg6F16NA9pHKN/+AbF5UNZeyX1sT1LftCSvnBV8QwpzB4aQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B3991F01562;
	Fri, 11 Dec 2026 16:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007955;
	bh=oAavqkyKKMcHosd7eUPHdqxL/uLbI6GWW+IxZN+3OYY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U4J+3jbuePcUlcJ//6FW7jAN9JHQEiLP9sMhJpUcRx0GkC0JgbFWr8si7xPTj45eM
	 zws5EwiGLmq5hdAavPCDvPEAdKryrobfPyDxr1N5wHa6+YBFu+ts+3hEKiC+3FNkR2
	 P8OaJpSgPqnzS76LUJxvigbz9Dfbfg1x/8kYTyE9k/kN+vXBto2sPsZjqAMjnrb1wb
	 TTTmI6tbUDL1j+f0T7EEozugIlYUsyLUagVXojMI24wPN+Gvm3ccQ58jVaaG8MAnJV
	 2VdG7KQZYfZkg7isOApqR32/F+6Wxs8hoHbLdLLyvoaABfjm2ZK8U6JdXKlDAYylM3
	 1pF+K6QDop1IQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7EF1F528F4;
	Fri, 11 Dec 2026 16:52:33 +0000 (UTC)
From: Etienne Robert via B4 Relay <devnull+etiennerobert33.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 17:52:28 +0100
Subject: [PATCH v2] ALSA: usb-audio: Add fixed input gain range for Audient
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
Message-Id: <20261211-id14-input-gain-v2-1-ff9cd7043a39@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbU2nFAKuuIdhUesAY6SQFoiGc
 HcLunP5kvffXyGQZwpwSVbwtHDgwUVQpwRsZ1xLgu+RQUmVo5JlRNSC3ThPojXsRGoyLWVjJFk
 NcTV6avh1FK/1l8N8e5Cd9sxudBymwb+PywV371dH/KsvKFAUhdQlZWXa5LZqe8PPsx16qLdt+
 wCIxS7YwAAAAA==
X-Change-ID: 20261209-id14-input-gain-3a5400fa0ec4
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Etienne Robert <etiennerobert33@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007953; l=3076;
 i=etiennerobert33@gmail.com; s=20261211; h=from:subject:message-id;
 bh=9qtJ94D/bBs3O0HzkKN7JIRa60IqNtvjM5qe4659gAQ=;
 b=V6e7M1N+LQD6r5Vpjq9D/qVV9nQfl4vAfyMO459hZRct9UakoFkHZrHBlAdZ++GobC5/j0l5M
 ZPANJ92ZPMjB9zbNqNl0OXae+ITArlFQvz2IXpj7KhiNkIAmWVeLL9j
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

Signed-off-by: Etienne Robert <etiennerobert33@gmail.com>
---
The iD14 MkI (2708:0002) may stall the same request; I only have a MkII
to test, so the quirk is limited to it.
---
Changes in v2:
- Add the missing Signed-off-by.
- Link to v1: https://patch.msgid.link/20261211-id14-input-gain-v1-1-88049e593f6c@gmail.com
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


