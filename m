Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161427;
	b=wabjmn2BuIRY2EbbdwjWMHJD7OLrbgy9YPBSkalcxWgj6ok4W0cV8muqbb/kIB7SmDRT
	 mMTnf3D7DlBNP32pD6cDY6dzOTA3NDyv8nrakK2oNmB1SG+gDk/ZNgRNXCEZBfC9MiIq+
	 rjLNe2wPblbopiiAaXHTaCY/a926aOhP0ud2vBz3MWbZAKt8qe/SZPCRiNShI2NesHQoZ
	 t99k7EWFwRT3riHNoSj+gYlGb7DrQ5R7tHlitP1kpmOZTphl2UB54qrcJrlfjL0WzRQSG
	 hKUdkMwx22q7JUY7qPV0CRv0hyX5O/IfYfQu67t0EVJj901YPzE+nC/Lrob+WGzEuBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Io/088IGVFfcf4rkIjUaBzeh4mbGsnZZd6/Lp2tsJ8=;
	b=K881oWjnZ3wRSOJzm4yKe5ODpkI3gcBWvpA8Mn3dC77BedN5HI/9H2+DgFCts9arZMm9
	 vETNkIW6HarxGb2YNHsx0c1naCygcv+DOknpgI19EulW1pkxS0TXdt2PCM78IIMbDELa8
	 yFMyf1sfSDg8luLQhQ8/4X5eiaJuLAMF3i1L6AN4WMx3UvAAV0P8xy/dLzw0VxtJXKwlT
	 kAkHW1nMCvIJM2TQODCXO4H/QI+fLenc24PoZOr8NbB0V4BluV8QN/UMqMf0qZ7/OtZ3Z
	 9WQvsYVMnLhUfFGDfrNd5DsRRz/iv/7rW0jOrglVdABH7fAvwj3QuaYBUoKvQ+TCLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZzpodzq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC6B606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZzpodzq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1507310a7so558056f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161425; x=1798766225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Io/088IGVFfcf4rkIjUaBzeh4mbGsnZZd6/Lp2tsJ8=;
        b=JZzpodzqtjD088xUNX00SVikn8BKSFc1vyhtGaqIubFEpGnQtP/EuGjBWOPpUBgD0t
         E9GUgTnZhBztUvsKMZ3ySkTKz7MtsvMhYJBN1tfuHJF/HIZnKOQSTijNc1f2qTGYNoxf
         y0IKriOhBjs8cdw4qBtJN7LYIS7JgGw0wbl45Cp0B1CWljKSiUlrb7izng7PZWzKFnm6
         /3T3WUcMar4ZwBbdHRiooGcDsvtGwvxQjKkJnpSs3odoip71MjWYbmlvNnLTionfvQ+u
         SabOdVEmK8jK1o8FunJOiXHTnF+jfU5v3YSkvKwFaeVyt/RkK6O1bAX0RKhqCkf3a2of
         Hvuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161425; x=1798766225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Io/088IGVFfcf4rkIjUaBzeh4mbGsnZZd6/Lp2tsJ8=;
        b=L5MNXEh14k7/pEO67ziyuy9spqrrp3dckDqdpPKzPIgVPE+xzPvdDj5dBhG3iHEXuE
         eXsK+kqcd7y1/0jETE0Nc5K9Q2BCHnoLT9Nu/e5kKgpbi5FShjZ0OX5pzQOCf2/T8ShA
         2Qe+1XRcKT2GYv+SW/86f1xw9535ys5QUpcdl2Bde6o0APXJlSdn+zaXyfaTJcKs1xCK
         CAARKYbW6xeYCNOE94lXz9XxThAUeSyhU3LdD8JjoPIzLV1N7ZSOtzi7CU6A00QfpgrF
         REBRYCm/TKqCzXdW/S3kcbHDz81l7JlgiPzFmM9QLvUL+x5/TsanS4T669HIx0EPO5qJ
         QXmA==
X-Forwarded-Encrypted: i=1; AL+hErGdRbnPe16gtQpWGKiQeMfoC/M0vfT1IrQ4Z6OLYqXE3L+g0wZIUb7AmQ6BLbUiV7wn4vc297nWKv03dA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8bM3270PfQADS8mguoE+/N+ryr4CQRJcETcgXJ8Uyb3C+F9Zz
	13D1oyRdaqgUdr6vWuu3gokvuUkxZ1cTsdloq2F4YsLKpwE4/P4r+rlM
X-Gm-Gg: AZFdTZe7iCCdfpGBl4DZRkZuVAOzKD5pUz1s55wpjSPdlpRthyLDN+CWGO7cWibVk0P
	O6Y9e7SwGgtRmxLPzb2Qyfljlz1PIgkCRug22+v36Uu7crvAKmLQSz2XhDzjEBH7Pwm4uvt5UNM
	T5W/Fi/YZ1w5QRRejwysVU7eK+2HdFmCb8M+xL90qLZl2wOrMwfkoruPUxjGE+jx49tItmYauMu
	5gxac3rOzHPgouO/Y9Jpz74xRYR/6LC5TwMb1TrINtgHu8JGloaa5RaPbLz0nPh7vRPWGSX3W1w
	v0AntKqqECMH8Ky7uEasy+jtsuQewFq1QnsgUGcYteUAM0mc/c4jSrPY9LdPntEpfphSdhO6KxP
	pUBAI+Dale7kH0axxIcxxr+182hrHXYUynPveHhH5bPgjeUV1J4oCfAYeXz8QdcJcQ1vr+jrfXa
	14MLF9lBIm9H+HuNeMLAC18L6KmElomkRwj6jJZxXWgkq1tFpIluLegTKqUjHL6TcymDx0oBWzP
	xu5oFZW/R1gZ5UMztraw7gkUrJxVytkZcmq99rc8S7O2lRBHLnR0iu96TTvET1rW83PIp6ZwtPX
	0Q08fUDeOp8/Yd1ePk/lMrRRzLEqjpCR/Ljwfa3ZePd2mnVu7Hh+WR88z5x4slFyDI3ApNOBbxB
	P0Y6TwvskbscwK1YMN9Jkjk8v+Jlpl4pxOndLl2O7AHrYvh1Fi2YAmvjd
X-Received: by 2002:a05:6000:2995:10b0:4f1:4f2f:cb84 with SMTP id ffacd0b85a97d-4f14f2fcc3cmr4900206f8f.13.1798161425265;
        Thu, 24 Dec 2026 17:17:05 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:04 -0800 (PST)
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
Subject: [PATCH v7 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 02:16:49 +0100
Message-ID: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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

The Lenovo Yoga Book YB1-X91F/L needs RT5677 microphone bias for
TS3A227E headset buttons. Restore detection after a headset swap
during suspend and restore the amplifier outputs after codec reset.
The companion platform series instantiates the headset detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v6.
https://lore.kernel.org/r/20261224235131.607267-1-mauriziocasciano7@gmail.com/

Changes since v6

- Serialize opt-in jack reports with card power transitions. Trace
  button releases and document the sleep and locking requirements.
- Charge TS3A227E retries only after the card is ready. Allow one
  delayed resample if a new interrupt read fails after the prior
  retry budget runs out. Coalesce repeated interrupts at maximum
  backoff. Release buttons using the last state reported to ALSA.
- Add Fixes tags for the RT5677 register transfer errors.
- Check core and digital power writes, force the digital write on
  retry, and serialize reference changes with codec reset. Check
  D0 under the DAPM lock before attempting bias repair.
- Acquire amplifier GPIOs at codec link initialization. Tie their
  lifetime to the PCM runtime so card rebind gets new descriptors.
- Block volatile GPIO reads during restore. Return -EAGAIN on a
  transient request failure and use saved GPIO1-5 directions if
  suspend intervenes between request and direction sampling.

Built the series on sound/for-next, including per-patch x86
builds with W=1 and Sparse, plus ARM and arm64 object builds.

On Linux 7.4 under QEMU, exercised card rebind, jack events across
suspend, poweroff with pending and running work, and injected bus
failures. The tests use driver functions and mock register I/O.

Tested a Linux 7.4 backport with the companion platform series on a
YB1-X91L. Adapted the core lock placement to the 7.4 layout. Checked
s2idle with the jack empty and with a JBL headset connected. The
microphone was detected and play/pause produced one press and release
before and after resume. Amplifier enables stayed low at the checks.
This was a silent test. I did not test playback or volume buttons
on this revision.

Sashiko flagged issues in v6. OpenAI Codex assisted with analysis,
implementation, testing and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
