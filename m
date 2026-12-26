Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322054;
	b=Zuuc89AJX3DhogwnwmAx10jN+Zpy6kJzt8oep7QcKc/L9WjVqBM9EfVhbvIt04EK9TQa
	 x+u8KDeunuq1yNFNoVy0yK6z1A8qe5RpTO2bF2ePQmuwYX4VWcfLIBG4JpYslNEjRVVQL
	 zWS2YyrpvP5w5kf9kBSmJ8cSXDmMYlBUJ9+5nIY1iP5cXRZ0WF8LbjwwFohL6cUYDOe2U
	 J1NHmYep/Jn2U/zcYYinE8RXmP7w87wiTxxmtYVOJzSREkIqHCRVT1lcIrH2G1GhyzKon
	 e0g1XvMGf81PzHCvB/8eKdvzMl8s3lRNRPHyRb7HzoSm0yd469hZP8iLUUqUtsPKDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j8uaBaWM8L40hFh1c301CLAU+50Q/K16lofcx2gQ+AU=;
	b=DucHRAiPkOPo82NGmCpg5Bx+d8mJB50esFE1yCyizTs86cMJaTPPP8oEr7jBSaAbPsex
	 yXt0RIwFnrl0EEW5dzWlIvq78RVx27Xu7BQgcr2c++jEQ+aDI3c858YYVNDsOCEkU9A6Y
	 mVyp+6xyQ7RRmhZC+EQ/BdmSx3eBZp5ORyMU58WFYcLu0A83/BAnhQWZoYdjhRXpOPxWh
	 CzFIa5LjnK+zYS/Sn3XTmiCZUaDhaS4LTXy57dnOi7QF1G7DiCMP6k5SUn2iAIIUPpH2z
	 VO0DgUnZdUAIFE80WUBkQj3MzFi0/mufQ2m5WXEh47YqwvnjGt9v1YEx407WX6GHm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAZo3SBH;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5CA606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 21:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAZo3SBH
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2690295f8f.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322053; x=1798926853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j8uaBaWM8L40hFh1c301CLAU+50Q/K16lofcx2gQ+AU=;
        b=gAZo3SBHGy9rPfEXJuE0zgzZ8RVK5aI+LrzVZ5IUfHKemn0MTa50r9XkP4IWYRTHx2
         uj+8EvFn7txe9bNeQnmcMu6ib8Z5INZgTtOpOlVPef41ysrv7E6tOd74z+5IR6jy5f2L
         zvsSxAaghwVsHfNDpyP+rGBv1CI0Vz7npk62OS6OJuREX0mULHqNg9v88q0puM5YHI74
         2YyoarEkC2n7fw702Xx/pVVzVuih/E/UicfwRCrPTmGtqjyzlOW7oBfNOcl8+swdN+iK
         QqOdjdZeSXb1PqKt7KCW3gjPbwk2JaWogQQWbIWwHJi+tLq76Tc4GUtEd18iNYplZn1x
         rhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322053; x=1798926853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j8uaBaWM8L40hFh1c301CLAU+50Q/K16lofcx2gQ+AU=;
        b=KQR3oB0BT/wGnJR/coGlXKrNIbTB4K/8lB/L50gw+pYvhwGTtdFA0SMkdX1KJ9CCUA
         cN/om4zeTCI2hNYKP3TpvBgl1sVxMn+sSTqiF1IPhaKeLNwpI379n+ZWsgAYUw2ujUnh
         YdCvQNPyWK/eWJvUivQIwOP7uWA8sbvXgShX5SszFdND2H9uWyDE7DdmQGi9rQEgMLEj
         axt/HzMTxZP99727HwRH23WKDHd/6m6BJKy9g5u0tLeSk53yHmKPtkfVzYn8oOipXbJ9
         gAzPuwV65519leuZAFFKbNvlvL7LFQaVfqqdGZdWPFiUo4nhUe8td8VKPyVCnfpOZppk
         lHIA==
X-Forwarded-Encrypted: i=1; AL+hErFVclo8cLGOt3K5v/TlkXssv2dirWkrVap7I/lNlV31H8+PiD6o8raWz3N2qJ1PTMZWDBw+rfJy4oJIjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpn3zGwF/GBelP6zh3pFD+P7hOjSHN2FxaRkZPn6VJ8IF06leZ
	sFZHeRCGXscglibWH/+p686Iod+4urXANWr18A5TL2FsK69u+hCzodA6
X-Gm-Gg: AZFdTZdLXN/n7C9jnef4ugEtefc2PBoYZnB/SJjJtEPzfRMt+6AD01YZ83t0UMKNuIX
	C55JOVwlKyt+Zu8+meemJY8ENcPHT4euMAQ7c2Vk5tB0eFylhEISWlKbaowJZcksOnsydLdn1Cq
	a0AdziUII6ZI9Eml8E3v3md758LxpQfbgmG1n4pfRnPGOJciCupvukZuP+OAOtZBycIrHVuu9/v
	lLnGbrzc/4P5+4Bwio16e0UEavcHI2yN3CwwMYd7jO+aK+ZUVKbC36GbiUKnoosqG/hRmYnx9kH
	+3FF5PS5SwTR8+91/kCl/WCqyV0pvj1ltQRizohLqmk/lOwZgnGzv6oE1ejEVAgkjG9Y0SLmekB
	U11IWo2ya2CvkpkRlZt0e09ieO4Hoi+JR5jwX0IrzY6aV09Sksy0fCWoHj8dy4La0Gjjfm3sMiU
	yThhkw+EWIvG39y3GklugrBRke9g2pYnpLeLFZ8KHKpjV4bxrAY5MSb3/JY0BgTGmOLbe6Ulnx5
	9aU6Y44yOEwwf5gE157b/7o6OEM6TjX6ETb4bWELzCwe9gO3mO7FegGmrQF7qzv92Rt9E3+v+yu
	yl9eg1L6gktBzjNH5tgLkR7oEdhA0hSrydh+ojEAMT8tvX0xAHWDFp1L+dTiDBtFdZl1NVQtFBu
	Txw/Ii3pCYqIMFolm7EwWHgJAxAF8xTT+oC0=
X-Received: by 2002:a05:6000:430e:b0:4ee:223e:c7eb with SMTP id ffacd0b85a97d-4effbcc6e93mr20393900f8f.23.1798322052519;
        Sat, 26 Dec 2026 13:54:12 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:11 -0800 (PST)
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
Subject: [PATCH v20 00/12] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 22:53:52 +0100
Message-ID: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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

This series supersedes v19.
https://lore.kernel.org/r/20261226204914.1546866-1-mauriziocasciano7@gmail.com/

Changes since v19

- 04/12 keeps the retry count at its limit when reserving a final
  sample. Distinguish a reservation from a queued timer and check
  for same-type replacements separately from report reconciliation.
- 06/12 preserves the outstanding sample when microphone bias
  settling replaces a retry timer. Clear it when cancelling recovery.
- 11/12 blocks GPIO6 writes and register-backed direction reads
  while cache restoration is pending. GPIO6 uses GPIO_CTRL3 and
  previously bypassed checks protecting GPIO1 through GPIO5.

The other nine patches are unchanged.

Validation

GCC and Clang each reproduced 12 writes and four direction reads
during blocked recovery on v19 in a 24-case GPIO model. None got
through on v20. The Yoga Book uses GPIO3 and GPIO5, so GPIO6 was
tested in software only. Simulated switch reports, key events and
timer behaviour matched v19 over 480,000 steps. I also checked
settling interrupted by an IRQ and recovery after a failed latch
read on the last retry.

I built the affected objects at each step on sound/for-next with
W=1 and Sparse, cross-built for ARM and arm64 and checked builds
without jack input and without PM. Sparse reports the same signedness
warning in soc-core.c as on v19. QEMU passed 120 checks in 11 guests.

On a YB1-X91L running a Linux 7.4 integration with the card hooks
adapted for 7.4, s2idle passed with the jack empty and with a JBL
headset connected. Microphone detection survived resume. Play/pause
produced one press and release before sleep and another after wake.
Normal removal cleared both jack switches and disabled bias and key
detection without extra keys. The test image included the separate
LED fix and unsigned and out-of-tree modules.

Limitations

- Partial withdrawal can produce a volume-down event before the
  switch reports removal. It can look like a real press.
- Persistent I/O errors can exhaust recovery. Jack state may stay
  stale until another event or resume. Lost button transitions
  cannot be reconstructed, and rearming can consume the next key.
  I simulated transfer failures in software.
- Failed cache sync can delay bias readiness. Persistent pin write
  failures may leave an interrupt disabled or a GPIO unrestored.
  A DSP power write that takes effect but returns an error may leave
  the DSP powered after startup cleanup. I have not confirmed this
  case on hardware.
- The hardware checks were silent. Userspace can restore a different
  volume on insertion. I did not test playback, microphone capture,
  dedicated volume buttons, SPI hotword operation, legacy SST or
  rebinding on other boards in this run.

Sashiko flagged the v19 issues. I used OpenAI Codex for analysis,
code changes, test harnesses and patch descriptions. I repeated
both functional reviews using review-prompts after correcting a
retry reservation lost during settling in an earlier local draft.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
