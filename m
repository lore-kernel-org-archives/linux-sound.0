Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286699;
	b=wXY006OmSJQLeEz9+lD+EhleXFbvnW8qdPeOdFE/pJ/PMQvzSepuBKXwdT3cga8wLSSc
	 uR963quiXwoQRTmS1vA3M75XeS8gc1FpfzeJ4do8uJUQ8xluViDCniuyUSWpq8BlsCM/u
	 Sol8Nm7a+pSUpfmh+LAEKWSy2z3GjCTNUNJGkHEsm+Z9h7Xxxx/cn3889B8tvz+Lzqj6L
	 as6bdwT+W1io6LXXPP/22LpDYWQwHqekcNfjTcn4LZWohm7DoTTWbZ8v01v2ebOX1F7CX
	 aJzGbw1hNAA5irYc6dPssDOjqJxuS4mYAxY9Hn/DTfGKNqZkle8EYMYQJ3ZLenW9l7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t8nfJEASAeCK3JQ3vLYuxLWKMuhjWpo2AxIL7GqEltk=;
	b=BTdR5w7lYbK5151Ywac0DlLHiXjtNOLtnHTAz2VFwoJ0U+extkIGNHbT+Kl25COnexLJ
	 VPiQ1FUhRPhmbwZDaO4+c4X6JKMxD5Y/Q6q2vwKoxfYsAXpAT0bWUMdQNK1uoCdlHAsWe
	 65MMy6Kc+rB1tb76x0PfezFJ0cvf94Eccxf6RYQ+Nv3lACzqNJ+PX3Z/UkQSJ28cP9pd7
	 kQ/xgsCILETpwF04RhrIyon+VEoEGesChyMdkyMsAmxssp+tM00ZJRI1ZrV0lSxAGZHe1
	 ZPSO0lKsy+AZn7Ov/+4Lg5/VN069qGj9S9RHEwXHLGseTVyY0e5iogDYt5bFKM22yAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xleAKdEV;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1CD606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B1CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xleAKdEV
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso30675595e9.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 04:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286697; x=1798891497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8nfJEASAeCK3JQ3vLYuxLWKMuhjWpo2AxIL7GqEltk=;
        b=xleAKdEVDZk4hKcDQVi0z4woidWrGnyOGto6lIxq1K3QY+5iwRjJ4iufWkGCIREqTn
         psePvPG+GXlMrsLk8ri4aZO4ETYah+9vm5CIcKGsaffg/BYtsnRFcgKft+rbhBse6UOK
         Yd9LxuqO2cbnlb5+U+aMxus72OHeBSOwpfXJJpv8m+RGTXEtYk0wR2gimpkjpVSJ+Al+
         WedyCnaR0prNdZqAn6y2kJJEpZGErI50PuGoEdHkDE/lQyLq2xLuNIGugKiBtuWiM2ty
         uTCDJv/NMBwlzujC0cnmP8WwGZJPqkD2hi4BaOBEzCWfkh9jhaT7Ym1Qpdg7xPcvCDIr
         msUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286697; x=1798891497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8nfJEASAeCK3JQ3vLYuxLWKMuhjWpo2AxIL7GqEltk=;
        b=udz/vcRn8HPxPVDFNsRHAhS1YjPXyOfptCj7eK2/vzOn8EQOdD1RKpixIK/neswnFh
         GPnlXOy0X6CjAgewiSxLIAQy9bZ5KtS6H6DCYF0AOiIPApCTw4XpYrhvftqmSl5pVPHU
         yoyntjFC5VeBsKjG+/2S7SjdMmxq0523NutWFTPgiDt9ae0GrBRG3e7D+ZrOGqIzXPcz
         Vbm5UNOH9U1kzjh3TDyDVky5mEYSzxIqD7uncCtP9ADLhs+QP3kC4TuGuWx54611XWqh
         gLFpnrwzA3H6LjOqIjYZAjPLNHDP6MRcusHeOIcobIbI5DL6VU4te2STRWKjv84bz7pq
         IpnA==
X-Forwarded-Encrypted: i=1; AL+hErGfCqLo1o/al7eNg93AOCTZ0qEu3MSJ/juwx1mH7L2LeiR+TcXh8PIsbUKYKMBaJitF3CzScVja+1e/QA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfEBi5pAqkOxjKO2AZvGBQ3h9qWfl+KB2PaZxVSXENU+BFP0rI
	BUNOi/DNNSYnSWX5167sY+EboCPuJJKtlDo/BCz+2i/NXBgHCARcbHb4
X-Gm-Gg: AZFdTZdwBSCJ97a0xOpKRFrjEuyG/4kZ4azpIMr9HSwh/YySGt74u8HiJg2V5Snb3fG
	nar4CoBtLKZ0Tx7nzeC+EtMfRqPm6BoVTAekuLs9g0p37c+QGRYpCujydTsmOMBByZZXAaoCXov
	qGMLoE7hgnoZS81DYOaGufdLW4b2BDQO6zSB2q/2fEIjxB88eLVJuSuFvAmBom0kVEAmiVL8R3X
	9E93GtiAQjFyrnczHIZmkQ4TL/NzyPtsFwcWgrerFm9S1RU9ZwIC/fyTjNfRWQ1oHXjGX4t76ie
	I7j+W4DKvgxFhWx761w3RevgqIt8ISZF/og0PRD7PwfF9gMTa9+qGXdW0Pgc8j1vlq27o+mLOqo
	0Y7TODYYX/wGGnQ4mrT8VcxU5kB8VlfnLK6JBNRHKDKi2yPKQw2CwBN+Em0HLilNTNDR/J+gbnP
	KzSbsw6SY02VoaaZC54s32kv69cnYb0d96+fPUz5m4L0PPbG/QsxLWCttu+9hhZPd2NN2Ro8HDn
	gAC2d55S4UX0jYKcNq4mMjI89vgsPjsbVK8SbioGEmy7IVO5bnUXAvL+kQdjVhuiLTu1FxQVNZw
	hdKy2EZ6U8pnsORkpUESvBDTBcDOkjLUefrf0MjzCzGHxemrqXCqoThH7wBhCkckYrbGeJ5tqbR
	lMupc81YIssfS7hHlVC6lBkFIAptI4B9orw==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr242466055e9.23.1798286697206;
        Sat, 26 Dec 2026 04:04:57 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:04:56 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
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
Subject: [PATCH v14 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 13:03:59 +0100
Message-ID: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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

This series supersedes v13.
https://lore.kernel.org/r/20261226001341.211005-1-mauriziocasciano7@gmail.com/

Changes since v13

- 03: Drain any stale key event before re-enabling detection.
      Keep detection off if the read fails. Move detector
      registration and key mapping into ASoC. Validate the whole
      key map before registering the detector. Notify detectors
      after bind and D0 resume instead of polling the card.
- 05: Adapt bias cleanup to the new detector callbacks.
- 07: Retry a deferred shutdown before powering up the codec.
      Serialize register restoration with IRQ mask updates.
      Use a DAPM guard in the VAD and headset bias paths as
      suggested by Markus Elfring.
- 09: Clear the component suspend flag after a successful
      direct resume on rebind.
- 10: Restore GPIO output direction even if a failed transfer
      left the cached direction out of step with the hardware.
- 11: Drive the amplifier enable low if the bus reports an error
      while enabling it. Still attempt to disable speaker boost.

The other five patches are unchanged from v13.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested a Linux 7.4 integration on a Yoga Book YB1-X91L with SOF,
using the card hooks adapted for 7.4. Suspend and resume passed
with the jack empty and again with a JBL headset connected.
The microphone was detected before and after suspend. Each
play/pause press produced one press and release. Insertion and
normal removal produced no extra key events. Microphone bias
turned off on removal.

These were silent tests with the codec outputs disabled. Amplifier
rollback was tested with injected transfer failures only. Earlier
partial withdrawal tests sometimes produced a volume-down event
before disconnect. This series retains the existing key mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v13. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions. I also used
review-prompts for a focused local review, as Dmitry suggested.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
