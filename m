Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156299;
	b=oKKRXovRTS5oGP+2cNum1LLsQcjfoiLgTBnDC9+aas6mIHXKUdomdXRiDN7Ey+zcVcTJ
	 RZr0k3Q3UkAKgUmEaL4Vn9uW6i+8BOeJdocBuLqCvDCSAsCeQ+FM8obDFnwrFpc/3jsQG
	 lFTfV3kGT9/HXzrwNoX8G9QPTE3wuuhtcKCK//QbnKSrvyH+fEvVFyjblvMbknttSobWZ
	 BGyiqLDv34NYnYl4NhysDHfrqECn8ZBPxdCltrlNZaTMxNrMIeaSRgYudn2X0TwfWEc//
	 YcuaLeu2AnbbVVGKTi95ErdGdPcLnjjy3rXvldRWPtoZTAXS4v/wBPFiMUSksbUVQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9l+q2jEwsINOfVAP/d6n3q3Lz5ELSNjPFVNPpAI1mE=;
	b=wujgz8fltYwHDwPEVMY13yehXWObfu6lMq2nttUb9Tb0kWlgJnp4BpEN5VmykVfCxPUt
	 iANri+fxDfV7WtFdnkjILxqO+B/dsW8OWfBR55ahYZWv4+n8sw0AN6jueW60wjz+6oXba
	 gimVOAvKuR9TUH37NcF0Kd5IkRMgiun0zJ7hYh6AfhnW4ERjQuWnuF+DvQwuaxo3plZWE
	 Fx7gZx2nrSYwnEbz6NNXqolB91UtyOoFcnfoXd79E3+iv2BwfcJPTSuk3YN/h8SKdoAov
	 ubKv92g+OoQWq4tDGlg2qeV07kvavz1k7z9NqbBYcAyvtV10UJw3bENNnBMvKG1GT5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxkEXIHI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9597606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 23:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9597606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxkEXIHI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2048213f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 15:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156297; x=1798761097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9l+q2jEwsINOfVAP/d6n3q3Lz5ELSNjPFVNPpAI1mE=;
        b=wxkEXIHIx3AQOz5YuQpSIXpYT9ECKwzKFpOUAHgLBJp//RDN2885ZtFAnp2VMWpc0p
         oeyxgXAvee78o7pkyf00o7qRtwmncR+zyEsKO0Jj3x3G8q1c5nT5vPYkV2V28bHuixpa
         ZBjgCNqc36tj+9XGldYXVmQg9Pbormxayfi3nIzislmIkoX65upG4LlgUJNtSN2E0mFT
         prJxdC2u8ZDqpsMAWpDd/x5H9KW51hxwTOsHhyFv5oKCSC2VkcL/CsFPOqYhWHP6IPJi
         L0wqv84rMkP5882eT0nHVywGfbzdxbdFA1ZMRwhTPLIds1hTq4H2bp1k3w0OpdZSobZn
         GFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156297; x=1798761097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9l+q2jEwsINOfVAP/d6n3q3Lz5ELSNjPFVNPpAI1mE=;
        b=ssDjC3YnyvTaKODcK6Dfz3jpP9TqVINVnLQVl/hCgQre1ecziYgTKQp6fn6G7em6+B
         WzjqcE0wCOHDAcjWbOWTWWAbe5eWozuaQ/HinXT7KwwDTbg8g/MLAvZDmUBgZnLHNMB/
         XbamShk+fW0FjgthCTMXubQRfoqjCeaH5kaYswqDaGXiiZkkCI9XjbrJTXhzMpValIVF
         UgV56eIb4JqtIwdMV6O/31lJ/j0RLglV0KjrFa/57vEeOOmvJmeLMHalkg3+D34LsNiR
         YNDw1i2SHJ/2w491JXZnNRI3igyTjvoHMZ86BBTqBNd8xwdphAY3va2Rd+r2dh4t/cun
         WsdA==
X-Forwarded-Encrypted: i=1; AL+hErG+jwoJatzhAFA1yDpuWAZw7FqgIrv5RlUUHZBuxSHfsKyeHeVe/CcArmBMRF2K9GlJN8h6NQ0cs3XqBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOy1CULajn/lS4gy86DhNqyYbeEG0DnT/eK9yzw1CqA3rKF0Up
	vzn4MrhKIXcEATHcrtK4rtK2Cr23SWAfoBH3pno28+vhfE5AodVnK02O
X-Gm-Gg: AZFdTZcl1zdEWFhsrOq7afI45KA1F+48H71UDP2tIvbXl5mi34Ac8xC7f4ZromujK0H
	u13dt+gFJR7s+XSSba0YqZzAPf0wqrIZmKFN9skl/bElzCaqPBDXH1EAMEJmxYvRsfQGSkmtOGN
	76i1UsEsvRaFb237YrejeOZdjJUMoq9AbqdidEG97tqC7cGX9rJssQBNDqrukyjDLFwn2vsCGP+
	v7ly/3VzHPZtNRE2Cx8KDbgDmMSFaWQTWBRYDtg6+y3jXVvLvDduPVSHi5jEsCzT+kw/mLQRBXy
	pnbLa9e09eTO5g0DEJ3sgM9aAxy3GCBu+c2WZahjS3ZDzjoc52wrhzRDwO7wfjXQ/AH3ljhKC36
	mgqM2zhUeVDu95r+c/F5KWE1GfpVMIB+98WybJmNYrKIf4jT26DfDrTYvkkldguEDg1zDbG4cH6
	XeUHmDMLO8GRLBImEwyBJHXDT0cHnUxsOzmChYJpHf914yrYZmT6uofXAiVMjf732n3A01iE5tj
	/9PE4gvDX2HWVBffuZpWAp9kRouONt+74BrqpNQDR/TVxMsIg0eCGGd3Hc6pLTd/F9PwnFZ+vhI
	moch+0JR85/KuTOoMxjq7JXF+wg0OAo8uzH7qArM9kS3PzM6XBvDLQFdP6diUl3C53fEDm6GXS1
	QbN8jd5cMkv8iJXWO3NGZnv2NmUpLdw1TwgA=
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr4575239f8f.14.1798156297204;
        Thu, 24 Dec 2026 15:51:37 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:36 -0800 (PST)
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
Subject: [PATCH v6 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 00:51:20 +0100
Message-ID: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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

The Yoga Book needs RT5677 microphone bias for TS3A227E headset
button detection. Restore detection after a headset swap during
suspend and restore the amplifier GPIOs after the codec resets.
The companion platform series instantiates the switch.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v5.
https://lore.kernel.org/r/20261224213427.405117-1-mauriziocasciano7@gmail.com/

Changes since v5

- Move the nonblocking card bind check into ASoC. The instantiated
  flag alone can be visible before the final DAPM sync completes.
  Publish completion per card after that sync so activity on an
  unrelated card cannot delay jack detection.
- Release held buttons during suspend without running machine
  notifiers or DAPM after the card has entered D3hot.
- Return physical and DSP register transfer errors, including errors
  reading either word of a DSP response, in a separate patch.
- Serialize the reference writes with DSP mode transitions.
- Force the initial VREF write and retry once in PREPARE so a
  successful retry also powers the core. Skip the POST transition
  outside PREPARE and while register restore is pending.
  If both writes fail and the codec stays in STANDBY, retry the
  DAPM sync during headset bias repair before taking the DSP lock.
  Complete VREF on the transition to ON if the output widgets
  were already powered and no new POST_PMU event ran.
- Track the existing direction and level on GPIO request, including
  GPIOD_ASIS. Serialize direction reads with reset and reject updates
  to GPIO1-5 while the codec still needs to restore them.

The wait for D0 still uses a freezable worker with the retry delay
capped at 1280 ms. A finite retry limit could leave a headset
undetected if deferred resume completes after the last retry.
An inserted headset need not cause another interrupt.

I tested both series together on a YB1-X91L with SOF and unsigned
modules on Linux 7.4. On that kernel the card lifecycle changes
apply to soc-core.c. With the jack empty, GPIO_CTRL2 read 0x4100
before and after s2idle. Both speaker enables and the headphone
enable remained outputs driven low.

I built the sound changes for x86, arm64 and arm. QEMU tests with
mock devices covered held buttons, delayed card readiness, headset
swaps, suspend ordering and bias failures. After two failed VREF
writes, a DAPM sync with no new output event completed the voltage
reference sequence. I tested GPIO restoration and DSP errors with
simulated registers. I did not repeat the physical headset tests,
playback, capture or power measurements with this revision.

Sashiko flagged issues in the previous revision. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit f50dfae46db3c0f59e625f8111c42162730b144b

With Best Regards,
Maurizio Casciano
