Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234035;
	b=rd7d4jL/nwOHMbeNhq2d5QbDFxBWTZuFrr25+tsMqig9UQc5lE7WtYPh3DaW6zZUSkD6
	 PEyLvrew93s7ZC4irWGyri5p/45quQ+3plREkwvdZKUVe8PFjAucqTykB9Lxa5cNp0OI4
	 EcSF/MUG1zie7u6+elXPXufZ4RdDJgeaqvvqz7+Gy3TE6PdArpPjwaZeAS7ahJECqeOnO
	 i0MoE4Ueb2NhwvzPD5sAbaUVcNiZb54x8XJ+SViO/5ip02a9TUW5HAnv6Op3kbxj2I+n+
	 L+l9XsEq190+Mdc684hh88NgpL3KC1ctcYhgp4bV6bYJZ842sfkogXBz9OHCqkLG39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7AXuZhvv3Xl8z6kn4K77vQY0+JZhfmeNcKshkVR/arc=;
	b=y/ibgNMnCAzR3nJmfNjRsQYKOcunagPQonsc3GdDTCgU2zNpHWwA3RW/EZ6S6tzZhSPD
	 toY/S89NTRFmh8cTj5j1Fbr9gHVO3iZyBu7i7tYKSX1uIYLx+grMYTOBICtsMQdCA/LeS
	 FlSKWmbxqvMd373vOuf+XRuIaZO2zVlmweonVirqnH13opWmOG/hAIaPXepTjWFvB2N54
	 0mRNM5jaqdWRRO1DyPmNTzQXfekGlb2xDVMk0wn9ifjj/32hjnqrhVumXFBeLVDbI0xVj
	 BnBKcFbBTfySq5weH3Q3Doa68Ry7xSSYOWdGCIbyEGG/vH4BphraBgnVNFSfi6UD/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ae6OGRmG;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D0E606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 21:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ae6OGRmG
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso25951615e9.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 13:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234033; x=1798838833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AXuZhvv3Xl8z6kn4K77vQY0+JZhfmeNcKshkVR/arc=;
        b=ae6OGRmGIBrG5+fjMasnxefYBr7OuTC3SsaDeFmccRESger83EYRNrh6AeNK4xnHtT
         IBCXgAhilBdx+qO9z2OF09ocTpvpgZKJSI612n+tI6pxIhBe+10LMIR0kJTarhGK6AQv
         Cwc1ka3Vbf9w5J6LxMVkDhDWMs9gj/rsj7D67mVa+fX0c2fjOBZt/HDVc+cat4AqR0+e
         xYBLiT9jDF+3Rv4TvXg1tT4ZJua13lr3SrIoP2U1oUtbxLfAKg9WO3DLZMyepHlzQf9V
         D+3/xz3yFl2seb+UAZjq1J1TrxbY43kYWo/OppRY1ttyrO85iCyFwM8A+9oJ+Ieg+kS2
         93tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234033; x=1798838833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AXuZhvv3Xl8z6kn4K77vQY0+JZhfmeNcKshkVR/arc=;
        b=iKJEzjNnH9QuzXdvN7PuMWwC/WN6FZvhK5HMXti85K/6xE1Do8wVhb4yvbfWedP+OP
         PBWolZdWv1LKrcd99j8uCjY+KE0M5ss/EnmWz/6PZ4gDElmeTf/sSDd0Yzc0R+WEUitZ
         Pa0F9l8CAba5d5bpgNEEpJDfWkRoQ/sOz8TMj34vT5Q6XuBOP192/gpreaEil37/OrHk
         yrbGnXq90NTCGkb7zU1jOiSJ6PYRw4LWABaogvWp4upDSXTHPLNnQLvWazW4e3ScSK+4
         0jTvKpRZqD9P1XsrZ+m7k+4AEbD208DvTWosgoEl3WEJ6fEZxn+vHN86HJjXswOzBmjz
         fiuw==
X-Forwarded-Encrypted: i=1; AL+hErHO3yZMPVoTJmXXTRw0wa5sI5N46UaCV7LQkvA4UnmIXxxEN7IyORPCY5xB7N0quLZJ86LUXVVoKRkpeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXYbaXVYH/nlCKUbl5tQnCoVxLsTOiebshc8V5i7+kTJfKByjn
	3A7OQg+W7tnb2y/KTxiwHfCGH16eBKEG0COFI648u/h5vFujRhFcA+XI
X-Gm-Gg: AZFdTZeHPo8AKIwrR0eGPea1P8Z3wRGfIUTX+AKfvb8YVzRrdCFKSMfCr2y6bV/+fyF
	8WtnXu4x2La4IttVmvVtoj0/CeCg/gYFI8J8kmKeJd2MxzWT1HfvAE9F/J7E6uOQm2Z/MdmAsYF
	pQwJHCgdt02oAGiIUPTD1jitz3V+aCDavOv4uoYMJk3DzFCbloEBjAMT/5s6eWldyztaJJnHgyx
	wosUfmp0xb1ERatujuUKNF4mcWqK+1zyLtC6dK+wd7wGlhporh2RcyWRHJ9wEGJiM4MU+vCWUx+
	ulDRgClPKIr1KqDH1W5UR74AyAS10hvmwLcpIF9AlJ+7H16hs/6uAGcUNKsH+PNJ8PcYysBYqGT
	8+bWxJxcSnca9lRqM266vOuVLGaAlpg/qp3W1VbwfI4nzCqaF3okYhfmmSgogHbPkTr1y30tRXy
	AZ7TRlX/siZ957+DsvdXdSPkq6T/HwRwtRMC/uGdkG9epMQJPs/nnVYPPoCNdZsp05RM+0VXha2
	waC7xLHzTysyUxsz6wMMU8ayCZpSO56NCY3vPAK3YfbDqblGDshaQ3TUy1ENgfVo2gHzrJGp6ra
	PLAZ+c/TjjuPBsSvpOo5I0sewJJyRRTzgCdfbi0LxTGZao6iqRGjp4jQCD/1HdeVuhPhtKgEQ00
	B1X94ASI3wOc0WnDvVRpO9v11JYDpHDXQud8=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr213229215e9.27.1798234033318;
        Fri, 25 Dec 2026 13:27:13 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:12 -0800 (PST)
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
Subject: [PATCH v11 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 22:26:55 +0100
Message-ID: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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
TS3A227E headset buttons. Restore button detection after a headset
swap during suspend and restore the amplifier outputs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v10.
https://lore.kernel.org/r/20261225183728.805928-1-mauriziocasciano7@gmail.com/

Changes since v10

- Drop stale accessory samples on restart or a new jack event.
  Reserve a bounded retry for failures throughout key arming.
- Check the RT5677 bias and VAD writes. Use a scoped mutex guard
  for the register checks after DAPM sync, as suggested by Markus
  Elfring.
- Serialize the DSP mode change with DAPM, keep firmware lookup
  outside the locks and stop the DSP before removing bias. Cancel
  delayed startup during suspend. Allow jack interrupts while the
  SPI transfer runs.
- Keep the legacy SST jack paused until the PM post notification,
  including late attach and thaw.
- Serialize codec recovery with suspend and resume. Avoid replaying
  uncertain GPIO levels and restore output direction on value writes.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested on a YB1-X91L running Linux 7.4 with SOF. The headset
microphone was detected and play/pause worked before and after
s2idle. These were silent tests.

During withdrawal of a one-button headset, the TS3A227E sometimes
reported key 4 before reporting removal. The interval ranged from
55 ms to 3.95 s in three traces. Both the base and patched IRQ
handlers reported volume-down for this input and released it on
removal in a mock replay. This series preserves that mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v10. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
