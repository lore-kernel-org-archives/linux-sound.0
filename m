Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294632;
	b=oCawOX1S3LknWZ7in45uFUx7HA4Jx4txgrgElKoTyBfVDXpC5W2Jun1dhie5iKcERv5W
	 KbiWY/5K8QjwI66l44s3vpEKao0Rylgxv8r246cJck6+8ZOKLKf+tSg1OjzdB3Uj4Fia1
	 LPsaqO/5DZYXrMwvsK+iL11/fyL5wN87Prsz2vfMetXku6PGIQvVLr98yg56ZgOXHddSd
	 33F/6kphYPwHnWwaovgTYfeBoUpsWkMU7n9jlL9440MObtKhH4Ydw/34D5fz/hyvYbyax
	 Kgykwul09HtbW+diEQ1/4AOs+gllmEcS0+xvlbw3h3jwp1EWbYon9gkpCtBzDuYDBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZCuZxZNqfeErlUWp8iZVwmRXsVx5TeEWjPtSG1jTWkI=;
	b=dY4dkzwPX/rjwMHX3jzuKeUhXqSlW52SgwNkz1ebDYTaNZ599iLnk/DaajHc94s9bRBR
	 Atk9RoGgHXFd8XfXh6PJvs4egb3pDQz8+SZoMDQMmfZpYIyU72E/tlEcHXcyHIcA9cN+/
	 c8JBVBlJBa9SNKO5FsNxpAt1t8dvUmG7wc9VCL++Q2QzDDMycxOjfRna5SgxgYiXhRsvF
	 5w0b+S1kPEgfCQl/riM2Gn9frjtVff3zj+teJ/FhLeN4Ca6h+PbB+r4X00Zib5bZksIVu
	 /s3+XSlQ3PciukbLcBRlfIXttRYeQUyZJbqhvN2iRK0UllsLj5zIJTrHoyLWLSHmEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f3WdNF2/";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD50606A322
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 14:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD50606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3WdNF2/
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2370781f8f.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 06:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294631; x=1798899431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCuZxZNqfeErlUWp8iZVwmRXsVx5TeEWjPtSG1jTWkI=;
        b=f3WdNF2/bFQ4UdgntwZrebEUwCTl3DlCg18PCUovIQJUx10Smv+JrYs7q0kBfDy4TM
         8VKVVkURxAMdVBxUwfBlJt1wK+1/C5JOt91KqjSoeLofSVZkErx83Lok1F6uEyNxp/XM
         PTmJqX9pqFTqTjiV53y7ENsSJHQ60xD8eqzAa3vnfNfzHldfRe3R9WbhjHWJU6Jgbjry
         l8ZOlgF00CKg1bIJp1ANQ0UJfCZbs8apBG7dhaJLzMMKQQ8ckR9K8SL4eLXOv2QDRk90
         NH4LcOq6FBI6yHXuMZkcEQXcKc0WvG6NsYyvZhcAO1IiO7sBpacPdQs3EQX6QG8rperC
         glzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294631; x=1798899431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCuZxZNqfeErlUWp8iZVwmRXsVx5TeEWjPtSG1jTWkI=;
        b=mW5XbxRuEiLJKun9uPF8ErMFSQ41M9uay3WotWcG/tOodMT6D9Wk+fgCbgtjzQfbkx
         6UgDIoPGosoLVegoGHz9WN6OW38hy+sBMLRBNvbQXug6ts/uL04BKHSTs7EF+MBAbdxH
         KiwxuTkjQ1eaw/m3PIXW4euwR2uTwrxZ/HtMIvKbqzPmC3dxSOSMnrK39IjuX2r65+X4
         c9ZcWuaILSEMAoIm9YOqnOZAA4TbdjGKmD69mjc/OpYoslRbQmqRWe6anh2qg8GpRNO+
         jTBgUzDAjarxpphHH9PH7ErInEW7zffsrq7sGyquavxNsR/0utx6VOMPTZqjbHmDtLSl
         N/cw==
X-Forwarded-Encrypted: i=1; AL+hErF2SQAXPaBxOZXTTbJlYNLJp4q3bqAgu/TglVd+hNBMz4ECFv1KWritjDYA9jM6hOhZPbez0gV6Cu8rpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEEGBRlwIE5TWMgxnXLIVsx/yaOK0ORhTcV0J51YvoEIheKlLz
	2owe4NrciD6JgkhdYtt80Z2jQnsLrJInD4w1jcIm3AXrv+9DKWJDLp/I
X-Gm-Gg: AZFdTZcBygi4WrHZKj0Irp3/Q3PfpnoVEK8jQCOH8gNup02j9pdZNNmvv+qoYpRsFnq
	OfuZdycKg0pPm/hDRUV+haZD7xWAu0L1Mn7yJ9Yw9J8spngDDE7vh06A39h6gqcGPxDPD2gY/Qd
	RJ0Nh6jQRgnhoMFbIqtt/KFPAMj7vNzmzU55XnSR6D4kSVIYBEwYtGNBosywAjvWvPbhDUizSva
	pN/TIc439LQY5+iGfT7cvHrB1bx+UpgFHTodBQCp3ckmXn6ujQDg8md7DFuuU+VnDjssfEisye8
	TaJBQVg8HHoiyiXRYioktcuYdubo6TjH67eHbEEDY8NoQiiomwCDblMX922l3ukDiU/zDmsCKzC
	gcR397SqSqh/8GFrN3B0mWO352X0O8YIzbyn2oNIQM2upRBKT5eqkN+seTxq2+WnqCbjtwDYBQk
	7XNIKJA4m/+qiIevTbNRUB8zYKMO4fgWOXunqj5nBCa7g9In2Xvte4iHil04JxPdPTswfqgDFFV
	xBoXzhJ2rYksQVBvlWwwPz/hG0CCE7kxyQBKOcOHxzD3jYFK4PXwje2aS3bB/8lblvUQNqVKqt6
	R+dE5OssKqZasq3QAlCHuHh+mJ0Nn7MCzVPWPiaulEvDmSVYIi5vEOTkdmV6Q48V7/2GsskP+G+
	Lg7g31pV05veumrIH9fx2qkdT4wdGNbrggg==
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr273088835e9.15.1798294630680;
        Sat, 26 Dec 2026 06:17:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:09 -0800 (PST)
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
Subject: [PATCH v15 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 15:16:53 +0100
Message-ID: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
swap during suspend and restore the amplifier GPIOs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v14.
https://lore.kernel.org/r/20261226120410.773986-1-mauriziocasciano7@gmail.com/

Changes since v14

- 07 retries an interrupted DSP shutdown in PREPARE even when no
  bias shutdown is pending. Propagate VAD setup errors through SPI
  prepare before resetting the offsets. Clarify when the headset
  bias path excludes VAD.
- 09 serializes resume scheduling with card unbind and drains
  deferred resume before teardown. Cancel both codec work items
  on removal. Recover pending state on RT5677 rebind on all boards
  and mark the component resumed through ASoC after success.
- 10 keeps the GPIO direction sampled at request time until a
  failed write, reset or release invalidates it. Check hardware
  after reset and return an error if a requested output is still
  an input, so the next value write can repair the direction.

Patches 01-06, 08 and 11 are unchanged.

Validation

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built core and codec objects on ARM
and arm64. QEMU exercised card bind, rebind and power transitions.
Mocked transfers covered DSP cleanup, SPI prepare failures, GPIO
recovery and amplifier rollback.

Tested a Linux 7.4 integration with the card hooks adapted for 7.4
on a Yoga Book YB1-X91L with SOF. Suspend and resume passed with
the jack empty and with a JBL headset connected. The microphone
was detected before and after suspend. Each play/pause press
produced one press and release. Tests were silent with the codec
outputs disabled. SPI hotword operation, legacy SST and physical
volume buttons were not tested on hardware.

Known limitation

Unplugging the one-button JBL during the v15 test produced a
volume-down press about 42 ms before disconnect. The key was
released at disconnect and microphone bias switched off. Earlier
register traces and a separate v10 test showed the TS3A227E
reporting key 4 before removal, sometimes seconds earlier.
Replaying those register sequences with the base and v15 IRQ
handlers gave the same result. This series preserves the key
mapping because the observed press can look like a real button
press while the jack is still reported as connected.

Sashiko reported issues in v14. OpenAI Codex assisted with the
code, tests and patch descriptions. I used review-prompts for
two independent functional reviews of the changes, following
Dmitry Torokhov's suggestion.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
