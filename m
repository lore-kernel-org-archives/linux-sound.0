Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166810;
	b=c51WdIR+sGv8c1KPBhwsGgvIoUsKGHu22F3kwdbR2owffPTIM373/8P/tCs4XIgHqFSf
	 hpVun/KdK2Ip1B5bU/FaO13GyeBxX1M17TUDvkuQmJenBtPLu7TnzagFFSXFVkFPIsCYn
	 r8OPSuIuYBsMAXatT7PmYrr3VY8/iKeXHDCFbTGcaghZP8s+8az1zGs88od4SXSNIXA2q
	 m9QBTUTxuaExgSCwfT4NPGKFfDU7OivUncGdFV/bqKNkDr8r8qyvcbj38hyczx3a7nMxw
	 lCVOEaC+fRmEflt65GrLjT4gj/dsydBI0e2JbGbThX0i/6iQw9/G7n+p2OAHXo+91Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C764hic+iFZdVEE/9OY9jK1cl6IogyI/e2bAlHbgEKU=;
	b=Xe3coRMLAAVtJWZAY+4W30GecnckvNM6J1Fv3u+Oz2+ddXuVhpB7dIlSGnk6gDCly1Bx
	 FzLrIgsaqsGCGoCAldgqSt/9EN2Yis1R1KAEjZCrlQear7f+oKBnBHVmJyY7q7RECHA3y
	 g8pA5/irxNWCAlKRxod9tIV6BefaaFNZxSaNv9RS3WVjymZ/rqKA8XnolmPZ7ug+OG6oV
	 PoLWOkmhanaychahqhXSkoXLjLEj6bl5VXz8PRR03dTgfG8yIW32Fhzj6ubZ72HixdfcZ
	 vlaw0767lTXIxhWVdUbvzAzCSX+9jZk7oONYtk02zLwILB2SGRYftWahEXLTM/Wbyng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjlfl36b;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD11606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjlfl36b
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so9906f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 18:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166809; x=1798771609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C764hic+iFZdVEE/9OY9jK1cl6IogyI/e2bAlHbgEKU=;
        b=Kjlfl36b9XfL2KzLFQC/wQtMX6zsW85H+zZb9yxf948q3nHuGe6sQ2Zvo/1mEGTRux
         /s9lEFGsaePxvCfDcD9ab7e2FUChrMfa+JRPVMqj6i1wtrBF7La7Juntx3WWN6Qf5fAd
         qVqfcKW9LQhJOLGskqw9ItgbtnwYmJShT9wR4Yg+UCLtxFHdvxJzLFEHtEFs66Kj4W23
         82JHJ/m7ZX9s1WulakTT1XbjSiY2qDtKLLxSyJoHTla5yNISRhqFuSLBjTNfK+kpsxf1
         Xi99XRImZc2AzpDbhAVf7BOmNucbCq3BaPCBfamJZEJFi3+AxbYl9FW+X8eJu/1Lyv/k
         ckCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166809; x=1798771609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C764hic+iFZdVEE/9OY9jK1cl6IogyI/e2bAlHbgEKU=;
        b=VWGHe5fHsWI1WBiJEVIv2A0m8iVqy1wFNvNe6RnB/qLkcSUouqrWBhxqQ3ALTMAEbS
         X7z4apkK1eCwImdSmmZIwXHcbzPp+tzEFSuGqelNuTQRdRoCTrloret9Xbs/zklVj1Zr
         NF5J9yFI6cEhZWRtFtnnWd2axQCwO+aXuTNgxN3J7O5ZwfinrEkd7EGxL2yyQrjei4av
         Ul0gQ7XbFUpvKM6ASpHTpPeHyOobCL2LTMV2plxMhsT+iGpkVXKFR6rdEOtuxU5C8oMI
         8jG/dXcHydHrrOqOLCToWErGdp0ou1mykZpgIp2r+Z5DFbbI+9VpCjgWwJ63EZNN86yl
         x7Fg==
X-Forwarded-Encrypted: i=1; AL+hErEhF93vAnun78XW1OLOVbgJo6k1s+F8rklmf7hkjuq9K0BKoZAN1ipMAh8wI0/p84PFyUnew5WDjQ/Sdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNeE8zPNjAXAYtfOd2piD1J9WywZScvUiuve3MwOZHMsJQgBr6
	hmdcxIBUit6XAKbcg1eZVel9wEFBHa4iX1MnM3Vt3db5qbINOS+ZgmMz
X-Gm-Gg: AZFdTZdmQgA1DEbu2ySA6H68aSuiz+jZC8KJbJv/ODELaQGkNXwHLOfPZ3iW4ddq5FX
	EGHL+aGFDbqQ56tRe0Q/gnuJqvc/x5iAbuF5s4bA8VOKi7qvQvush+Qeszu+1XAXjBBFN1+fU+O
	I9T6g1z8jPQpOtcuhuKXv6DfSyszn3uHj/e0XGzYXYb8T/k6Wt5n6P3aH2PuBi3irRuFZXmyqrt
	aHqjseGmgPZzef+ktjQUMhEwA464X4iyhdtTDz75vdHJVcyfSEFfG+gN22Pbca7RvBF/LX6Q4Lm
	2W8t0LmD+i8VS3y76CYiNXHnXGBQj6ZMvP828SwIf/TWZWDf3V1mqj2h1JPdnD857XuYHyzEPZ3
	A3pK9E78MTrb2kL8pWsLM/warWcc1IBY+rlQ9Kuc2upQSDDKxBIXqr7uKUktB4db6P9u0b0xy/J
	ud5UrTyt8F8i02OhXUuMEEqUE67CTBvi+mSa6UFcZnjKaNBsIiPhnvqi0eBWFK81vUqykhRhMUO
	si5S/xyXYr+5WpfmtegEoT0y5ZRDyvK0RiqPJ5AiEERANQwCnuwydvErUe8iFBV6pp8/g4r/DNw
	e8Dimpwcad22soEVDejXHwqd2U4LXc/6OePaDP8DxQalMPAzpIOdShM7UWIWc3go5t9L84H3MWK
	hWDA5J8P6mapgcy3URqUyRalv2F/Dm6WRMbI=
X-Received: by 2002:a5d:59c3:0:b0:4f1:4989:6efe with SMTP id ffacd0b85a97d-4f1498972efmr9710535f8f.16.1798166808557;
        Thu, 24 Dec 2026 18:46:48 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:46:48 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v8 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 03:46:31 +0100
Message-ID: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore detection after a headset swap
during suspend and restore the amplifier outputs after codec reset.
The companion platform series instantiates the headset detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v7.
https://lore.kernel.org/r/20261225011659.702203-1-mauriziocasciano7@gmail.com/

Changes since v7

- Finish deferred resume and leave D0 under the jack report lock
  before ASoC shuts down DAPM on poweroff.
- Wait for D0 if the card goes inactive during jack reporting.
  Keep that wait separate from bounded I/O recovery. Allow a
  resample after an IRQ fails at either latch or a later access.
- Release held buttons before replacing or detaching an online
  jack. Preserve the key map of a registered input device.
- Obtain the external speaker GPIO in machine probe so the driver
  core can retry when its controller appears. Keep the two codec
  GPIOs tied to the link runtime across card rebind.

Built each patch for x86 with W=1 and Sparse on sound/for-next
and cross-built the affected core and codec objects for ARM and
arm64. Ran Linux 7.4 QEMU tests with mock register I/O covering
failed interrupt reads, removal on the final retry, late jack
attachment, held buttons, codec rebind and an external GPIO
controller that probes after the machine driver.
Also checked deferred resume followed by poweroff and the loss
of D0 between a successful register read and a jack report.

Booted a Linux 7.4 integration build with the companion platform
changes on a Lenovo YB1-X91L. Verified card registration and an
empty-jack s2idle cycle with all three amplifier lines low before
and after suspend. With a JBL headset connected, verified one
play/pause press and release before s2idle and one after wake.
Removal cleared the jack state and disabled microphone bias.
No additional key events were recorded. No audio was played.

Sashiko reported the issues in v7. OpenAI Codex assisted with
analysis, implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
