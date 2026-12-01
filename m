Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153134;
	b=nz6A0PHL8jshV13AoOqkqezRTTdqrzsiWfx4Xn95PxzaQhjoV0+dYUgl8drx61c1zdrY
	 6uA1NiXjt53Yv3ke0O+2A44MzCY4wg008nzGb/VgBUwizRm0+iQYYut1DIpMb2WZ2K7Vj
	 LtmBDa2WZmvAS4rsg59vBNx+Vk6BcRqib4TFMcsQ3mkSuBTb66uP5dmmJL4Gu0MqoE4t1
	 /8oVcKqfZDPaMowDxlNlpim2Jpkq7KUOYms1ff8EfUZP1zRGBVsXjbkgO8+WqglAbOk4p
	 Ydlv5+J0gJ7EQmJflYeRfobNC2S0NtKD5lqV48ExpBjq2z9QDwCvu6PX9ecBeXuciUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153134;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=d8qAMd55srjBBwvGxZBCDmUMk95V580LIVEK/LKLtDY=;
	b=js5FKgSB/QmLBkcJfVYtVQLaAp691NrpnSdTR3gv/a4pfBAVenQnpuifzNupPIROXtZm
	 2ManuDuS+WPu/8I3SxeS/Jj4QcFqPw9SPMqqMQUJWBZb/vBrg/WDw0pTuZ6xE9oRsUfTg
	 8ZMaavFArhSMZvJwgWEcX1r8X3ndwF3UqXPusUTTAS4AbCM9YDBTJ9GiU1cTQFuKlf6vy
	 b4H6+boUSgt9iK7Afy/vPYUmBogVOgMIzz99QjP+IJWwhD5kKXt0jKr+JXdu9ym85Ijyi
	 UOt757BuCgDIoFgXcoYnP1ze9UYL1XecqDmaR//6rd8SXdTWXtNKunAtcqjOMCi7QMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCuCBILM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A156A606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCuCBILM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153134;
	b=r3R4NZMkPDBj3oDdw8XCLGB4pNszDe1ThPyN8YTN+I9R2o62pwOx+V1EGtpc9B9dOt0L
	 iWG84wf0YA/OMlYJbA8g89whHVnxMDn1xOlcwM0+TB+7Es+Z4Q+4VAlALXE83wOq6N6Ij
	 0m2pIlBhHFtgvAf5aVyU8HKmkWXsm35MdgR++YOTbuTLa0/Y0GaLyFsN8dg0N/c8uZw5h
	 Hafqe83rPcLFmERyTAqNnChRb4PlCBJ5/QxujClFckOA0bVEVr/Ipc7xrtlxzFsiKTumq
	 aJz931K9sqn+bPGyU4V+vrOElgQG6ohKLn36UU0eAKAZqg5ifQA1ybsMQ1850rSMX+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153134;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=d8qAMd55srjBBwvGxZBCDmUMk95V580LIVEK/LKLtDY=;
	b=Jkgp7Yd+gef2a2WT56KdWQ6P5q+EbQxrjhAFQdBUlIM/o3NV55ybQJ26ID0fuKyPeNAt
	 amnOwKwDLN6HXg+Zt8LWCqRGAtRY6aKccCwcAQIPyIQsIPuEP98SBZHi1DW/ApCU1imcf
	 lZJswmByecVc5BB8SQOTAdmFok7Sly5AuaNL2VDnVEqFMUxZxKlGEZjwpL6kVXX8zxVRA
	 +X6ix9z81RaiyANuV1f/E7gtkAdciVjpdPkwHLv2dsbwgMLS+J1iYVkS6eRNxahj6Vasc
	 DLbjulefjUOL0uylbWWF5P0DwonoeqGrWfWaHpDNbREQUvFCmCsG4MZOeEjObjMM6+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F2301F00897;
	Tue,  1 Dec 2026 19:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153134;
	bh=d8qAMd55srjBBwvGxZBCDmUMk95V580LIVEK/LKLtDY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZCuCBILMSMPNU9g1HYmctunV8EQ0R8C73IQ+5nacZNHQYe/aiz4n1lrn9T3zgLdux
	 zS9duGZLF5OQazS+bDzgcPNnAr6udcO84Tf56DJbiXGsatD5bVl/zssGngJ8JMEX3C
	 QD8mXFXL9/yeuTkYYfBYUjvlJ6aulSpEpNFri0/KezbI1/Nv2kfGoPi4yyTB7dhXNg
	 EX5f5Xw3Go889Fl8Va9HCZzZQ9/cT9d5LtVajq1CfZqBvV+hGIatrEJW1f5SjY9loN
	 K+sXrdmfMIHl1WjU1pCbqqwMdS1kH0uCdKP+rMYG4KXVDDPNYb7/PsWQTkQ6hp9XsH
	 a0jMe5/wSWLjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F9334EFE2;
	Tue,  1 Dec 2026 19:25:26 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH v3 0/2] ASoC: wm8994: fix the mic detect IRQ handling
Date: Tue, 01 Dec 2026 23:25:21 +0400
Message-Id: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNyw6CMBBFf4V0bUlnGl6u/A/joo9BaiISCo1K+
 HdbXJDo8iT3nLswT6Mjz47ZwkYKzrtHH0EeMmY61V+JOxuZocASABvuceBBVLyqCyiKVqMsLIv
 rYaTWPbfS+fJlP+sbmSnpadE5Pz3G13YVIO3+qwE4cLKyMaBtXVo63fV7Vi5XJlfEUjjgrqKAX
 cWo1sKClCWqEvSPuq7rBwmKMoPuAAAA
X-Change-ID: 20261129-s2p-v07-785155fb235d
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153125; l=1935;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=lcLMTOTNePD2xKsUpIMpoum6w3EDPhx3fyu734lGAS4=;
 b=ytVbqlbT2Eounes2r5vrxnBauSyRI1XQUbmvNQvPvqeqDUUPmiuZCBmZqxkppS5YCpg1pKkZ5
 BQlNQZt++DjAHAroF8FqLFqBA420QwAyR+4tvSZtuxu9t32SwCU5pT7
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Patch 1 frees only the mic detect interrupt that probe really requested,
and falls back to the internal MIC1_DET interrupt when the platform one
cannot be requested. Patch 2 frees the Mic 2 short interrupt on
component remove, which has been left behind since 9b7c525dfaa9.

I found the first issue with spec2patch. I model-checked the probe and
remove paths of the driver with CBMC against formal specifications of
the kernel APIs it calls. The specifications are checked against the
kernel source, and some of them are proved in Rocq against a
transcription of the kernel code. I noticed the second one while
reworking the first. With the help of an AI coding assistant (Claude);
I reviewed the analysis and the fixes. Compile-tested only, not tested
on hardware.

---
Changes in v3:
- Rebase on broonie/sound for-next; v2 did not apply after
  905d79dffa3e ("ASoC: wm8994: drain delayed works on remove and
  probe error").
- Add patch 2, which frees the Mic 2 short IRQ on component remove.
- Link to v2: https://patch.msgid.link/20261201-s2p-v07-v2-1-80d13362a61b@mbzuai.ac.ae

Changes in v2:
- Fall back to the internal MIC1_DET interrupt when the platform one
  cannot be requested, and free the internal one in remove() and on
  the probe error path only when it was requested (Mark).
- Drop the Reviewed-by from Charles, the patch changed.
- Link to v1: https://patch.msgid.link/20261129-s2p-v07-v1-1-ed39c1bd86de@mbzuai.ac.ae

---
Arina Kharlamova (2):
      ASoC: wm8994: free only the mic detect IRQ that was requested
      ASoC: wm8994: free the Mic 2 short IRQ on component remove

 sound/soc/codecs/wm8994.c | 43 +++++++++++++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 12 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261129-s2p-v07-785155fb235d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


