Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913578;
	b=beHX1HuGjnIjP4VpjvKTq2ecHlmnx3n2vHNQXmhpxYc/myxSmpKGN5CxFQXScJ+ocZV3
	 Ch1X7TQZEdsSMfj3TRVdnSNJO36BxdryS7USvL2NyJbeIe6eVWeQtgo+9ZYpjcjrhbByB
	 5IQoYc91GbhkwRU4gkMTtAnzwh1Dlid2zULgjqaFQdoZ9m6BuWzQxIASjfWeO27NH1b5s
	 jSU8eG5xKJKOtNIS/RwtHrOgyAlM7FhmjLBuzvnsN3Z7Ss7IoHSdfKJY84zvf0zfWmxLz
	 dwgr+Gr4xOAtsN2QbHe8XbBq6eU6tZy6H/usjlyu8H3lbEf7Ycv3caed/jlIYMsVreQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
	b=JTK/0diFPN2OT3Y23SbRcE5hbrtwAW0hft9UDzPrHZwO1voNBFHtOqLz3MLpiwRKsPB9
	 Xv5ZVGTIIkC2tHO2srfaaWEm2hNWZorsFMeOPZX0pCLMK6Xm4vhUm6rHlGG8kNBcK11nH
	 VAJXYMNs2zsUN6H2e7UXoXfRCKh59cTr4t/bQIS6ZS1DJROPsT+xTjFIOxXGP4tWaXy15
	 JxTvdPlytza1TjnSngOYbms3StXUK22TRhdY89zNIiTJl3/08SCBdRV2a4RgCIR8M7PeX
	 m3FddVjIMjqwHt5Xdwe6GZwqFLzc8tAcN2BabqoGMAOXmeEkFHxyVpuD22sURX5LLDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m9i9lFlP;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11366606A330
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11366606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m9i9lFlP
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1292726f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913576; x=1797518376; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
        b=m9i9lFlP5F99qfLzHOKDTDvxiOpoX8bE+nLnoOBQKyDBOLnr+ShICknt7cp402OHvO
         wzvgPIL9f2i0qBl0Yw711HkR6aZRQjmQ6nYTcUNvdndzUBuGgO580T7F/i876tYBmqia
         58rGakqtpeS3w3hJdmPU+B6E4ajnNICuZm4fWWm4y4lLJAqTZqEc7lg12L52GSinQV6B
         nranxRM9OR1iuoaX4zNuu8ylgdF9bPd/qDEahQGLo9iF3Agj2Wy2mYkOyP8Lv4QrFlGf
         Lr8Bsy5LTNplRGxtgQ+5tVmV/s1M8PqQ6Ej9nVceh2gRDd6pJ9lUVFNST9MeSFLuTuq3
         XePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913576; x=1797518376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
        b=hvxLgj+UxUVBZNZf7Zzv72jwLK4MioBNKLMvc0yiqVAZwLc3ZJLrFczIFbl+kupOcH
         6Gow9/+BV7NyaVHFVBB0iDC2VMIGHTkUkKOLdD9jQTeeb2x89nbeKUaMN4e0C4XF5E1f
         cxDcJYMtsSVrsOjS37KgKRLgkypCSz/+nRb/HP2kCf3HCrcwfzZDKNWBuGLedW9Nifm+
         Vv2CRZu6wYJdJfReP1+ufrsPLPengYaSJs76c+/A88U9wa1dAxo4IkcbYEeYaAM0XOs0
         Ng3fwSWRnV9aVH1oa+mvsUGWT4bbWzO/HhNWULRrzCVSh95ES/bFJc3jtvVqF22U+StC
         jY5Q==
X-Gm-Message-State: AB4q+uEeJd9X1fVT2MsctHTqPVesGBofB7D8ky+vEVYbtqIHwh8TaYs5
	6z3lqVK1hUqCXFFAkckZ3DtjFm0P3rgyb2aA4h+Lf+YJSNrVKU561czdQOMK5SxebTw=
X-Gm-Gg: AZFdTZeS0wDq0H98ui1+aSFLQJP54b9CaQhtcVFtAyii9cQB76AdtnNuEJUq2XbEeAG
	WS8mTkai0A1jpkzvpi9IbksoXXeC8FLeZktF7x5GTP2VyFNerXem58UGkHhP+w8zFarjZoVCTOd
	Dj1WOPzTGb2Er/JxGcSysbMBODdTYgLww05UncFnqP3CMU7tTWOS9DBZ2bkyIFexFJEzMShpzF1
	KeFnr3WfMiyWCK5RnflvL3lzM75vDlkZTvhGXU7y2WyjDrCfA6S7j/dOgHgN1X4FwKArjL8M78u
	BLYMagQM0ik7z3J6p2j7McVjQy9vbWk83lJcm7Moq09w/hNPd0xSXkFdRdRrHIGMDr0f7IlaeVG
	xz1m1C7gQ5RMCE3eppYfY6LrJkn4uM0DURy2jkmo3qbWWcrE926FHI/p5W3SkOZ+tV8t6v3d0K2
	16dWYARmacZoEEHvu0r9uUa6dv18G+UDIKTeJrNdA3kFL0bxDCFHwi7LUgybu/dgctqBcOIzgsn
	cbrVmyjIR+M8zXXJLspp9NB9J2LbAfA+GND+nzb0H7LFd2YdKXL61PbY5szdgGJJ5U/jZyLuddI
	wjolUPFj/PWQBtfn/csIOcbAEfp0UIpIwIWPRwRW2MZKY1cVBQ==
X-Received: by 2002:a05:6000:2304:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4e04940b60cmr11070514f8f.25.1796913575314;
        Thu, 10 Dec 2026 06:39:35 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 00/14] ASoC: qcom: lpass-cpu: fix issues
 introduced/reported by adding sm8650 lpass-cpu
Date: Thu, 10 Dec 2026 15:39:23 +0100
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJu5GmsC/yXMQQqDMBBA0avIrDuQBBtqryJdxMlUp1gNGZWCe
 Pemdvn48HdQzsIK92qHzJuozFOBvVRAQ5h6RonF4Izz1lmDy5yEUN83fzU4pqCKlFZ8yocVYwj
 GchNrTx7KImU+Qzm0j7917V5My+8Jx/EF3bx3iIAAAAA=
X-Change-ID: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2628;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Idf/8dusdZq+ZM9hRIXfEN8nXCbXR4iII6rLFchQe2I=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmg+3YsLIOldnKJl/TRzTCrlbvWkhMuglUiFtpZ
 OtZS4QuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0RwlD/
 4uD+Jf8P4nVTvGYCdmygL6L1ujSGcAnC5ihvw87zWi/eGDBRxae/VO1LBunv1bEGI47c6HX4PXEYMf
 X4t8xVlyuIQeqOhJc0d4/CxRvMNIZRu94XDT0FRzCnt6czNoK1Ba1U7Lh8GD2Zi6R1cbTLsehX5Ksw
 6ESH+29x07W5mzqvKnUrbaTGvg+Eb/5+SV5+FLvrbbrmJEajo8cczCu0YxoV3ypAJ024tqHz+Lf8tZ
 T7JS0MnDYJ5RWzCmoTjGDbiwxn/54D6Iv0Lp4N4TklPKfb7Eya5ppgQOyFqIEJWb+2mnp1wxW4/tbV
 CMcArxMdh0ySOSUlEp9R52BOt4tZUgH+E87A5nsUz9EkZYzsSxOMUtjoJFzMqPWdo0XRDCAEtlZP/G
 ECwfQgVn9uTBtVGliQMrT8GyyBB4lpucVWi/pF+koI/pQFtW/C09NCKE9ArRB7rdIglp15PRgA3XyK
 hHGWHvfnN1fnGiI71JU1y+gdcXasdSHeZpG0JumlMVfWptSTJk76CPrquW2+mQVUqHRgVX/KlxxsQ3
 AmqLtKhdcs5Nwz/yfWyosTWkNA9B1FpCE8LZooQogL9w1gYHAVab/TxEgcPjfvaG3dw1NNmJdjys/e
 bdasM+zuJNg9j9SlsJY9zMjrQNTnQtlR5hP8Sb/I7T3lG7zrMlRaIl3HmoOg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset fix issues introduced and reported with [1].

First the Shrika addition broken the lpass-cpu usage with
the sc8280xp card, but since Shrika QAIF uses the same DAI
indexes as the DSP but is also a DSP bypass, the lpass-cpu
detection broke. This adds a lpass-cpu specific path
and also fixes the Jack removal reported by Sashiko.

For the lpass-cpu, it fixes all the issues reported by
Sashiko, including checking return valus when mapping
and setting memory clocks, race condition in IRQ handling,
LPM meory allocation race, probe order and bindings
regression for sc7280.

[1] https://lore.kernel.org/all/20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org/

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (14):
      ASoC: qcom: identify lpass-cpu links by their cpu dai component
      ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
      ASoC: qcom: sc8280xp: cleanup the WCD headset jack on lpass-cpu links exit
      ASoC: qcom: sc8280xp: fix the lpass-cpu links handling
      ASoC: dt-bindings: qcom,lpass-tx-macro: restore the sc7280 clocks constraint
      ASoC: qcom: lpass: only map the RXTX & VA LPAIFs when used
      ASoC: qcom: lpass-platform: check the LPM regions size when allocating
      ASoC: qcom: lpass-cdc-dma: use the common codec_mem clock rate define
      ASoC: qcom: lpass-cdc-dma: check the codec_mem clock enable in startup
      ASoC: qcom: lpass-cpu: name the codec DMA regmaps
      ASoC: qcom: lpass-platform: fix the interrupt handlers race with close
      ASoC: qcom: lpass-platform: restore the codec DMA registers on resume
      ASoC: qcom: lpass-platform: fix the LPM buffers mapping lifetime
      ASoC: qcom: lpass-cpu: register the platform before the cpu dais

 .../bindings/sound/qcom,lpass-tx-macro.yaml        |   3 +
 sound/soc/qcom/common.c                            |  28 +-
 sound/soc/qcom/common.h                            |  12 +-
 sound/soc/qcom/lpass-cdc-dma.c                     |  78 +++---
 sound/soc/qcom/lpass-cpu.c                         |  71 +++--
 sound/soc/qcom/lpass-platform.c                    | 296 +++++++++++++++------
 sound/soc/qcom/lpass.h                             |   1 +
 sound/soc/qcom/sc8280xp.c                          |  39 ++-
 sound/soc/qcom/sdw.c                               |   3 +-
 9 files changed, 365 insertions(+), 166 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

