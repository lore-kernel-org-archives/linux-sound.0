Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798829034;
	b=3ldLKpnopTJU8qm5V4x7Y2zR6sVGIZYcxCPXVPBNvCsMhZWHkrj5WWYBnEagSjtVoner
	 XfEUItRYLC1IRseNM6XE9l1dSo2OV3RJ338jC8uD1IiUubHGqG/SOxmWxM2LMH1tg+ThP
	 0hotfHd1uD2QWuB0zo2rHRASIVD2QN0l/cKJRWG08W4jarARX4cQrYKh342bO8DTlyTbz
	 9Suxj1264y7GM3b1vygRFA62AlD8aUxF754Wa71ZPNB+trQJZthNlLuv7zXSTt7UJyA76
	 vieNwJ8flDp/f3O9Sg4c1kbAXNP93HE5eqN/Xctw0eOyukFCUco9BxP2tP9Gv7yisqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829034;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cBbdFBR4veIgT3+Sq1Ipbvv3gF4dbUYDA0s27SaAIfw=;
	b=5YwmL05Uc6NlLq4pcdVn+sObH3fcQ2STByJITcfSi8oSZpuoiBgyvEst2Gvqs8e4dMST
	 o+DQpKTneIgabjfML4FmmOHtdEG2/yytkimlqUkapFgaxCCpLTXlkg9HSfbOoT1HXv59E
	 f3FqukruX7la5eoTYCHP6ssuP1p3X6Izg5IJwFgJoAolNNJwzc1U8iGBWl9dFnLJ9yiCF
	 h8GpKrYdblzPXraDN9kFstOP9Bxgh7t3aTjds69Nb+jtNfk4FmTKcfhvNbAQZrqBOuH7r
	 hAYKxv9SYU9JPi7kyhqxCSXtstJhUky4+C2mgu5skWez3bZp5nn8sqAkvZ2abbw1Eig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXGva3oP;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71613606A68D;
	Fri,  1 Jan 2027 18:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXGva3oP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798829034;
	b=Sx4QCgIjhpQnHpYuUI8VYCf3HeDEMU7I7BuddYoQ27bNOkBIqbl9KWZ9kFE0lt28k5Ie
	 QrpABa8jkmJ5nofUhyyl3b3/aXWPmtfylY7lXnAq9O2hkL43IKiPql8rwVyuLbJ0SwJco
	 Aj7gXfRMTSNsqSZKIBpSjoJCVP0ZheXKrVovPle3kxKWuNADszHPdIiRKSpvdUdHSARA5
	 75x0aSLaV+txa2dSp0f54CcHE7jrD/FyuLw6lk0b7U6VoQ2zPegZZLedwlhIrnPYz7U8I
	 IYzbde3E1Q0dlxvfevptVKme6QsAVmNkNHGojmh6GnumShiksNpUahzreJaPXZq58wA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798829034;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cBbdFBR4veIgT3+Sq1Ipbvv3gF4dbUYDA0s27SaAIfw=;
	b=MiJj9k3cBIld2jIBvygLQC3Htk1SMKq/MgLnT8bid2M/ThEE7gvOtM4qJNoDXjbA1V4i
	 iEnFpqjMcEM9DIZ1dmSOkLs8RxrAx1ezPXvnGk0nowhomJL+GONEeELNjIy+qPMVyR0qt
	 GFMBQPDqKovxlAMCfjGRFIZuhfdEX6PV0x3FtR6u+iAVZR1QzkanImyRgcmqZO61dp6Aj
	 ytO76mJxofONVNtRu3Fz4WK/6wQiANKNdmUrnYM1sl9vX2QAZyZgVAAWtOgnqzdJqw1JR
	 9NdKyZrTskJS5mQ8E2fKxHXcvBRMAWGstmJGTyac/gFe8mivHMtrA4n7lIQdr7MK6CQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 679231F000C4;
	Fri,  1 Jan 2027 18:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829034;
	bh=cBbdFBR4veIgT3+Sq1Ipbvv3gF4dbUYDA0s27SaAIfw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DXGva3oPGxJid/e98Ce1SDRa5wbseaF4/f5/IR68vnFO4FglE5KeOWP0qDFWaplCm
	 MuRVo6arrUVdGWKqBaAMxcXB++xzl0npu0cmHJNDI/Bi3s3BtVd7fllKJma92lVRW0
	 oJemmdfiLjtakmcy1HwoahdtI2KpSUUufrA0p+Xc2jcdVdTpXG/EZpw8bmq6J3TNA1
	 9xwNlHJYQRov2ciyu/D6e+4bTRDFbKhgbmH7GgvDev+RYYLCINIr9b2Z83ySZB+FE/
	 QJnedqQvD5Sw6LMc0qhVRbjaDh3oRbyyRVaYrCVS4e41rLv+H/hURi7s5uyemnevPz
	 W42SgOHCxQKhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBC0E55175;
	Fri,  1 Jan 2027 18:43:52 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] ALSA: usb-audio: fix clicks from bogus feedback on
 the Topping D90 III
Date: Fri, 01 Jan 2027 13:43:50 -0500
Message-Id: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2pq2WBBW/odh0ccAo0JNi0RD+
 u8Crl2e5NxzF4gYCCPU2QIBZ4rkxxXkIQPb67FDRm5lkFwWQsqKuYqzFtEZbe9MqNNZVdqhkgb
 WyTNgS+89d21+HF/mhnbaGpvRU5x8+Ox/s9i8P+lZMM5UmeeWF7oUprh0g6bH0foBmpTSFxu4K
 Ca6AAAA
X-Change-ID: 20261229-d90-feedback-154859ade52b
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798829032; l=3706;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=fSiSOc7BIrGyNyB+iej5JvzvRaB5EK5oUAGq3805acM=;
 b=yyo20qFHseGdNwvkg/7+z2A/NB69NI1hzprWOH4UdGMtpu6F2xNS1m8Kg5pCo5Yl37AvWfqHr
 Yds1poekkiyC9CriYYS8QXdziHQLMsrF5swBPbyrCqMb2Zm5s86YxvH
X-Developer-Key: i=vbabiy86@gmail.com; a=ed25519;
 pk=C5vwS2dqUOSYoYcu+sm5CIMKNJCGxzm+SJ9z8Y/Ecno=
X-Endpoint-Received: by B4 Relay for vbabiy86@gmail.com/d90 with
 auth_id=2050
X-Original-From: Vitaly Babiy <vbabiy86@gmail.com>
Reply-To: vbabiy86@gmail.com

The Topping D90 III Discrete returns bogus explicit-feedback values for
about 12 ms after every HID output report (its PEQ control).  Linux
follows them and plays up to ~9% fast for a moment, so every EQ change
clicks; Windows and macOS ignore them.

v7.4 already has snap_fb_quirk (from the Mayflower ARC AMP), which
catches these values.  Patch 3 enables it for the D90 III.  Patches 1
and 2 make the quirk itself more robust; both came out of testing it
with this DAC:

1. Keep the last accepted rate, not nominal.  Snapping to nominal still
   left the odd click during long bursts of EQ writes (dragging a
   band), because the DAC's real clock is not exactly nominal.

2. Check the feedback range before the quirk.  Otherwise a bogus first
   value can leave a wrong format shift in place for the whole stream,
   because the quirk catches every later value before the existing
   re-detect check can run.

Patches 1 and 2 also change behaviour for the Mayflower ARC AMP:
implausible values there now keep its last accepted rate rather than
nominal, and the range check runs first.
Dimitri, I have no way to test that device; does it look right to you?

Tested on 7.4 (CachyOS, clang build) with the D90 III on fw 0.57.
v1 at 48 kHz: a tone with 20 EQ writes went from 3-5 audible clicks
(up to 20/20 on some ports) to none, and continuous band drags are
clean.  v2 has been in use at 48 and 192 kHz: a usbmon capture of band
drags at 192 kHz had 3453 bogus feedback values (3179 within 25 ms of
a HID write), all ignored, and the OUT packets stayed at 24 frames
apart from normal +/-1 clock tracking.  At 192 kHz the DAC still makes
a faint static while a band is being dragged; the USB stream is steady
then, so I believe that comes from the DAC applying new filter
coefficients, not from the driver.
Patch 2 was checked against a model of snd_usb_handle_sync_urb() fed
the case from the v1 review and 4000 random bursts of bogus values;
the case it fixes (a bogus first value) has not been reproduced on the
device itself.  I can share the model and the usbmon captures (Linux, and Windows in a VM).

Tool use: I worked on this with an AI coding assistant (Claude Code,
Claude Opus 5.5).  It analysed the usbmon captures, traced the clicks to
snd_usb_handle_sync_urb(), and wrote the three patches and their
changelogs.  I ran the listening and capture tests (Linux, macOS, and
Windows in a VM), have reviewed the changes, and can answer questions
about them.

Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
Changes in v2:
- Patch 1: return early on implausible feedback instead of writing
  ep->freqm back to itself (Sashiko review).
- Patch 2: replaced.  v1 reset freqshift only when the rejected value was
  the one the shift was just guessed from, which missed a bogus first
  value that lands inside the snap window once shifted (Sashiko review).
  v2 runs the existing out-of-range/re-detect check before the quirk.
- Patch 3: unchanged apart from the comment wording.
- Link to v1: https://patch.msgid.link/20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com

---
Vitaly Babiy (3):
      ALSA: usb-audio: keep the last accepted rate on implausible feedback
      ALSA: usb-audio: check the feedback range before snap_fb_quirk
      ALSA: usb-audio: add snap_fb_quirk for the Topping D90 III Discrete

 sound/usb/endpoint.c | 34 ++++++++++++++++++----------------
 sound/usb/quirks.c   | 11 ++++++++---
 2 files changed, 26 insertions(+), 19 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-d90-feedback-154859ade52b

Best regards,
--  
Vitaly Babiy <vbabiy86@gmail.com>


