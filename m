Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318162;
	b=ke0A7DyfZ7xr6dg/B5Odg+jCz3pd+gvUdjvb5XzWzlKGmTYaPYWh6FgXZFqWswh75KUx
	 kYgUThUwKpVgfm7n/MDwcrCFCORzQVRkal63qNoFsAYuLWBXY3RiKD3GmHcaV1zYH6SHl
	 ++UiSIad5lGPtjLW4odTd/wcCHe1IptVwsXx/z34kpRMq8vxLAI9TAKZARHm2E16i3RFm
	 UUgldC4pfGU1Lb0FBHUM2P3tz189jexrGEDtxv7WtB8B5C2goczkLwq6K9iUmFNQR5oA6
	 I8YcWTk24jRU7SD30a8KCPiHhrImnllXtXp4syDIXLSLl1y7wqKvPdym1fFA++0hEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QuiU30R8rwi9nN+9Dez2BOTnRh8eHdKNFlm63ArJBZY=;
	b=pJmxRIsIhvbi7cTLMXTWoiiKBEenf4q68efwrxQJR5w6DYakcREdU9jzkP2LN/lmIxRD
	 MysmcjMlr6UVyGJe/5+gf0D/ck9id9WUbvM72htikWM5zeej38/RlfdwBcwCi1DNJ8U+I
	 HKq/ixwScoc3gpFNNRdnzW0S6cjzz+cuVyIzgds8gHgu53soPYHqeShWo6hVPW1muxY0r
	 uwlQvWgCNUosvQSqC09zcQCRqMtdw3nMzEoQc6D9aPVv5s8FRpFZ0XKC2mdQ2xcnknLNt
	 oDco+V9ia0veoaRlJNuf5w1+VMwRmZTODCiHNj2Ogxz66C+kzQns6NsibSiCjsG1ahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZYr65cH;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66842606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66842606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZYr65cH
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1141531f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318161; x=1798922961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QuiU30R8rwi9nN+9Dez2BOTnRh8eHdKNFlm63ArJBZY=;
        b=AZYr65cHA8Uhnj9ieJqOlaQFPQwWzwq5kxxarN5iJ4lfOy0GmSdBIds5iKOOE4QNYo
         KU6PyTJG5PN43rNSEfP6BzgdFr/ul2jTkPYKwn15viMeEA1L6Sfc+PJTX6F6KoaYFED7
         ygoDvyaz5X/Z8jeGCR0CnNw9eqiKzW/1htOVKkAw7NoTIkuEcHfnblTQeL9kidW/I7T1
         ESyyAT8gw94pdXbX90rUSeftBBVa2PejB06S8TVi2iVAA2IQqaPneTgR8IVt/FTi29MR
         bPQzkeEbgXMAqQ9f3RhyC6TvcMu6dOx/uPxVO1WSBQNrC2Ewdi+rULSuzo1RK1grUSDI
         B7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318161; x=1798922961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QuiU30R8rwi9nN+9Dez2BOTnRh8eHdKNFlm63ArJBZY=;
        b=erFUaR02SF+JjrNkwaWP8ZupqV9qO20wEswZaOf/nbUNUZPMKuws0gufr8W1Nc9828
         rtF0GqtAKkpKjLxfE+kiBs6yZO+Zg+3uO9JIrxXGV4yi6R6saoxMDQXIzWo0ac/RagOu
         1yzFBEELgKtC/H0cHi1Q2L8Ht0nRtxmDGfddXHXF3NPARVi1M1K8QTaFvJyBO/AzetCc
         km1B8S4LmP2mtZRpCjNNKQ0cSvv+/IX5L/wIPpIHoC0Y4qk7yRERPswjKlUCnV4OwyXf
         I7eveRQ2BWwKKYffOSI4dOumzU1LH40Or93cvaBwVH5NtKmJFZSDvD3qcKxPBuhfG4xw
         6qiw==
X-Forwarded-Encrypted: i=1; AL+hErE6EUREY+CNr1TeV0MkUmvlwQCHYBEnTyFI0aK+Q1RRFi5jVg34EQLNmc+Xvuk9rkvueTWAjW90oBiGcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeRw9bY9N6aCsvTlGa6xTBIQJUmtDzZqDO6/DR00A2qBzLUEge
	cZSptryyFcInvgo+EHWON1TCA6VuktZlUR1BTEf3vMs0vfmoIWt1j7CzXH/hpw==
X-Gm-Gg: AZFdTZcxmC1uB8mqDVbi/tiIXDDEHZQSg8p9RAgqanIPnAO0VK/2kCCRhC6PRxO5Ysn
	+dj6pvVl4wJ9uKNq0igSWgD2C+vwSSrcIJdM9d1tEwYlRPHKgcjxkprwsPlNE9Mb1zltGHQXrhL
	L11wqfKVrMzoV5Rbf6Sdcd3/S6VLqL+qnIOBgBBiojXgJSyIxr5oQP99VQ4DjzMsyvWIRQwmtyO
	Oish8EjcDG4q/WPYCEDOiKm8WE2UAuuqaanE/qqqVk9HrYhNerfj+rU7vC3o6/XowXpFjKUJ8Xi
	B1VY4fVxd/b4Sj5dxi+eWI8FHqa90K/9DmNcrw5yVK5gLSDCePu0B/IqwXLfKKPq+yKDMOh1YPx
	zi3sixYidmHdZzEYChTrPF/k+mTTYHWEuoojhLpqlEUVYjUpdgXy+IUlvlmHYNmhQCYkMA/aN/m
	czbkdULOMdF+t4hTqbzAFAU3rFkxgayn53on7Pd+jC4gI6GMJY7/ulGnU3dX3p35U98+0SfStPP
	k9HrzDUUcWRAxKhcLgVZ3zQcrr2Ju3w5gnPYDr7Ulwt7T0n4wlgWHoP96Yfc4rKxkxXCdRkYnIq
	1+2e3ydu5AILsL14rJGypb025zY1YN6ieTmnL86vJi6vEYD8hGmdgxolvOR6kDZO4nlsDF13eaW
	oeQaVUru8QX58wlNI9KaG5Jik8Fq2A9Yez1M=
X-Received: by 2002:a05:6000:471b:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4f00dc0af06mr28631634f8f.18.1798318160574;
        Sat, 26 Dec 2026 12:49:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:19 -0800 (PST)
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
Subject: [PATCH v19 00/12] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 21:49:02 +0100
Message-ID: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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

The Lenovo Yoga Book YB1-X91F/L uses the RT5677 microphone bias
supply for TS3A227E headset buttons. This series restores button
detection after a headset swap during suspend and restores the
amplifier GPIOs after a codec reset.

The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v18.
https://lore.kernel.org/r/20261226193124.1454905-1-mauriziocasciano7@gmail.com/

Changes since v18

I split patch 03 into two patches. Patches 01 and 02 are unchanged.
The former 04 through 11 are unchanged apart from renumbering to
05 through 12.

- 03/12 moves detector lifetime and key mapping into a separate
  core patch. Share the button limit with ALSA, use a registration
  accessor and unwind a failed late registration without calling
  the stop callback under the detector lock.
- 04/12 handles both read-to-clear latches together. If the last
  recovery attempt reads the interrupt register successfully but
  fails to read the key latch, check live accessory status before
  giving up. Discard incomplete key samples. Separate reconciliation
  from latch reads and centralize the last retry slot policy.

Validation

GCC and Clang each reproduced 20 stale reports in 96 simulated
final-attempt cases on v18 and none in the same cases on v19.
I also tested failed registration, cleanup and a subsequent retry.
I built the affected objects at each step on sound/for-next with
W=1 and Sparse, cross-built for ARM and arm64 and checked builds
without jack input and without PM. Sparse still reports the same
signedness warning in soc-core.c as on v18. QEMU passed 120 checks
across 11 guests.

On a YB1-X91L running a Linux 7.4 integration with the card hooks
adapted for 7.4, s2idle passed with the jack empty and with a JBL
headset connected. Microphone detection survived resume. Play/pause
produced one press and release before sleep and another after wake.
Normal removal cleared both jack switches and disabled bias and key
detection without extra keys. The test image included a separate LED
registration fix outside this series.

Limitations

- Partial withdrawal can produce a volume-down event before the
  switch reports removal. It can look like a real press.
- Persistent I/O errors can exhaust recovery. Jack state may stay
  stale until another event or resume. Lost button transitions
  cannot be reconstructed, and rearming can consume the next key.
  The latch failures were simulated, not injected on the tablet.
- Failed cache sync can delay bias readiness. Persistent pin write
  failures may leave an interrupt disabled or a GPIO unrestored.
  A DSP power write that takes effect but returns an error may leave
  the DSP powered after startup cleanup. I have not confirmed this
  case on hardware.
- The hardware checks were silent. On insertion, PipeWire selected
  an unmuted headphone profile at 100% while codec outputs were off.
  I muted that route before continuing. This series does not change
  userspace volume policy. I did not test playback, microphone
  capture, dedicated volume buttons, SPI hotword operation, legacy
  SST or rebinding on other boards in this run.

Sashiko flagged the v18 issues. I used OpenAI Codex for analysis,
code changes, test harnesses and patch descriptions, and ran two
independent functional reviews using review-prompts.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
