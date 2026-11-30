Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073793;
	b=yZkLcWI9fSU6sWWZBtM6OuP56t8u6QE4/BrvmJEyO51qJA0VSOHdT7H7Hy6tNtVyfZH1
	 5ozXH39fQAZM9E/CcXcYThdXD+CoBqWQ0oWfUVanqCWTNp+T36yvV6wR75ny3bAa3Z/Ak
	 WL2UalChy+MOz7b+rcn+4ZdOuTAwHsmli6LsuXyWaOomcR+CblStPLYFVLZA9vvS+JfG3
	 eQsAazZAXW94iFAFAlNW/5t3nIOhJEO1//Yns88XfG40rsWJHI+e1wvPwM5MFVMJcyeGp
	 4bTpVMTNs301Qe5A4SpdcKr/D2f8xOiVu2yHgms1hCKY5wJii8H6GXUMHFnzJ2mioqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
	b=5FJXZPqhh8LCc56RG4YIcnNdam4iI2PYT/MsppgFfOnWHBtKLq3PPBt6M9dGCBEE7ri4
	 mLw1/s1uXoGfmrZfrs9tteyXFsObNZB5kGiGsu3gtwUEd0ZSqY6Omqn9TtyiEmStaOESd
	 rppHH0zSX9pSQM3q8761KYREt76L0c45L6893u4AbjFvVSLFijqsGIZ5VCpxDDuqceXz+
	 0ZbTX33EeTTpf9ziUT5IB+/3+JaljDlN2LGnYp/uF3e1ZpVEYcWIZzmyk1Z2oPey7YJLh
	 bfdlOZaxGOtk4KHLPrNUaxJSMJC+AoKid7nu8gt+trWT3CckFVaUXjlB5L2TSqgxLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ezkQE6c9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OO7XCHpk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE689606A31A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE689606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ezkQE6c9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OO7XCHpk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQOU33186566
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO
	4nQe/9dA=; b=ezkQE6c9CBIENlnpYfxVOFq25Z+AORBG7j17PMO6hPWO+x0KwU0
	e2Y3ueh6ycTtJedfvuwn6xCk25yERs2CqFSyfUmqfaM/c2ybK811drYwv7tTQ+0O
	lbcDBS1iDFHPwmyx7BNQputqJInwJ6uvUGo1eEgHr392KiJtc0WMWsWEfa2SPNOo
	yqIUc35UU8WqkW72EUI0N08rm5HFLrFPa9zO4WZC7Qat0K41dWvA2pv3cY4Ukesg
	AUiM1Ni9mhbMLXtblsdeSjRDISTdViEGw7ppDvFjTvAQJY1Qq3zjLiJEN0mHWaLc
	LaGzaRHHrEK2adaN9cSrLCUG1WUo5tO0NQQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9s7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so271605985a.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073791; x=1796678591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
        b=OO7XCHpkSG+/BYeUQByi0FLOJn9UraasnkFKxyhm46VoZSoMyjDcQ5BhOPTmtrxq1n
         8SVmR/Ei0/596AAcQuGE4hUtuZB4KHiQBfFVeRdy3+uCWsrqMbrknnT9ruiMma3FJs3y
         pb54b+wfuUTS8jciA2B6dIRlj63YMXbAjiOO3f+byergHGBcsY/Dt4dlreK3cJmltcKX
         kZiv6oZN4pZ/SJFcZ8NJoxuibInN4nDSGgWYzrEE3NF1M5+x4AqDW5IjK3AV7F+yDR+f
         cCZpQf9UUYmU8FyQS6xRfG2OHFhC1Z7RWNBWqDqc4GwrY2+IJmqS+KKUCpM80qVKZ3JT
         oQvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073791; x=1796678591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GV9X5UkoMMS+pRZ+lAoRN3a1UfU9tVsiabO4nQe/9dA=;
        b=kLGXI4yQaDDIbZWKeSES13d0tmkuHZIcokmIm4C+rVrvdp0HcGkc6EnaWpE5A23Gm3
         RTESjkRzpJc9veP/5XmM6rbI1Gf9V2HRfnNCjWxlltYm+xcdRt7rCERM5xnWwsnRGqKe
         5JWqswFHnPy2+rihoA0qsLgn6/M81jyOJiaFTF3pYmQDcLbdcFgS5MyU7xN2/t4UDYkG
         Ywyw7esKSFL/wn8EpfKuyJklrTQUbpjy0MdpzyWHlVjUgmA87XPvbggHBu8BXnekhPLo
         BFW1rFznRUmP01qQwD7e8yUUG5Hb8rcIVDc2ORE6/YKY8jKbgey+tBCiv8aDrzf7sAJC
         0NDA==
X-Forwarded-Encrypted: i=1; AL+hErEi7BrBrc7j1jwmrydEPr6rZn8+9gXL/AzTGsEbZ0FCOZHciUMJphP6AynFI85n+Av8LwYEFTyYKIMj8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/AV2xJ1QQrN4j+IEraXQQG2V6Vh3l39roDvDQodJg8VaRsXFMI
	b+mGtGg7ugFRLomHtfqUCVgefqQrsNOzn8F2ilvlFf4CzB4PvauSjM801cFG00K041I1e29o5jX
	s2+CS9IW/YtKFbmJiuTlf9OC74B9PtJmb0nFKmWc852OH/96fN39HPXqDsYmSHMVxTw==
X-Gm-Gg: AZFdTZeD1vDr4dTDXFRlpTNUBB0fRoPX9DaK04qkD4qyCJWjGFcG/8Jff9TfRjT/GzY
	rLh0WFJMeOkSpkbiPO5Y+7pB2hbVZcBcTqHUvnNqR5vWM8s/l8nL9pf5fsmfN0kR+hF1rGpsV6s
	RhnrwK+io2hUONv0JMZsz0Uff59gqu1UWAhoBL7NgdyaciwoesEk9W1FppBM7NHF8EydDMy9BvJ
	zajPja0aoQfjzQKXkpyqImb7boIGbABEmUFrSC+UQrLE/dO8qYG2UbB+O0m2905GlivKOVl2ozA
	ncAX+Lkyk3bJiXCKR/dPKJvz40pmv6DKuDCMN7f/ieXPdCz5yTnfditRnlvIa16TgvnKKh07UDC
	Qa7zbZm7MnMZirrkUZkrxI8ASZa7Uts2Wcs/uyU7kBGguc4uP5i2AjMHhRFu/K30s
X-Received: by 2002:a05:620a:8702:10b0:94a:168:aa94 with SMTP id af79cd13be357-94a0168ade2mr2736200485a.19.1796073790467;
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
X-Received: by 2002:a05:620a:8702:10b0:94a:168:aa94 with SMTP id af79cd13be357-94a0168ade2mr2736195385a.19.1796073789929;
        Mon, 30 Nov 2026 13:23:09 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:09 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Mon, 30 Nov 2026 21:22:34 +0000
Message-ID: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5hiW7offS69p
 uh0/Jm3nE6J1IW4BPFFLL3TOfZwLcmv7jEnsF1H9KmjtaxaGIRNdlj1oBZlsWtKXKfeUznMbCsv
 sE+66ndG4bKVcTpImmvxpfUz6Xvam7o=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de93f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=NEAV23lmAAAA:8
 a=olLT7kOCJqeWAwkjLx4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: rmRtcLXb7MwnpQX2c-7RjDh0zz0yrGY8
X-Proofpoint-GUID: rmRtcLXb7MwnpQX2c-7RjDh0zz0yrGY8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXwb81uhtfeJYP
 94WKbsBXVOCQqaxnAr1gVQeq3hXhlu/2zulBHvh5ISyNdB40IcqEyoHrX9ZCfdI+KeW0ieyqzDa
 1dNtSWjjLsMyncpCKI4iqRjIXCW0Goslu0f7lXNC5vnKxokakPD2SOCldtGC1rBszKJo+FWlzVy
 C8eNjsDNm38aQw2cefub0qT1Iz4Cnor6jv5tm6biiuc2z7Wqtr87w9z/+b+mTLkKlWL0xvFBaQr
 iFQE6fe/ZO6HzWww6+95Um38CegV7uPoN+7Y3bcFT2/u22uRYANvLpbjw+16bZJxdmNZmIda6Iz
 YR3jadFh7GoSnTMscXH4atu59n0M0ahenQLvRWu0Mc7OUgi/4vYAKJM1TuLIJKGAEcD78HYUG0Y
 Xf0WrW0BS9zGUR/i4+tK57ZOWm8E3XlxQgo6x2xv4Z06s1tVMs74/YRePnAh0dXck3eInmhJCPi
 +i6P5mci3aCYlt8pzgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Rather than a separate capture link that
userspace has to keep open, the VI codec DAIs sit on the WSA Playback BE
link, using a new multi_direction codec-codec link flag that makes the core
run .hw_params/.hw_free and stream events for codec DAIs of the other
direction. The V/I data never reaches userspace: the capture codec DAIs
power up their SoundWire capture ports and feed the DSP through a
codec-to-codec control link in the topology (the SP_VI module). The
per-direction SoundWire stream runtime needed to configure those capture
ports is added by the qcom sdw patch.

 - ASoC core: bump the default ch_map cap to 18 (the WSA Playback link
   on glymur-crd has 18 codec DAIs), and add the multi_direction_codecs
   link flag (documented).
 - qcom sdw: per-direction stream runtimes on such links.
 - wsa883x/wsa884x: VI sense capture DAI, die temperature as a thermal
   zone.
 - AudioReach: control links, VI calibration run with per-speaker
   events, R0/T0 cache and restore in normal mode, static cfg blobs,
   mixer controls for status/R0T0/live T0/calibration state, and a
   "Speaker Protection Calibrate" trigger to arm a run.
 - x1e80100: VI feedback on the WSA Playback link, speaker thermal zones.
 - DT: VI feedback for glymur-crd, mahua-t14s (Gen 7) and x1e78100-t14s
   (Gen 6).

A topology with the SP and SP_VI modules is needed to use it.

How it works:
1. The topology puts the speaker protection (SP) module in the playback
   graph and the SP_VI module in a VI feedback graph fed by the WSA VI
   sense ports, joined by a control link.
2. Starting playback on the WSA Playback link also starts the VI sense
   capture (8 kHz, 32-bit, one V/I pair per speaker), so the DSP always
   gets feedback while the speakers play.
3. Calibration, once per device with the speakers cold: userspace writes
   "Speaker Protection Calibrate" and plays silence; the DSP makes its
   own stimulus. The VI module measures each speaker's resistance (R0),
   the driver records the amplifier die temperature (T0) with it, and
   "Speaker Protection Calibration State" reports the result. The mode
   auto-returns to Normal on terminal state or graph abort.
4. Userspace reads R0/T0 from "Speaker Protection R0T0" and saves them,
   e.g. with alsactl store.
5. At boot the saved values are written back (alsactl restore). In
   Normal mode the driver sends R0/T0 to the VI module, and the SP
   module uses the live V/I feedback to keep each speaker within its
   temperature and excursion limits.

Changes in v3:
 - patch 01: replace the devm "always allocate default ch_maps" rework
   with a simple bump of MAX_DEFAULT_CH_MAP_SIZE from 12 to 18, per
   Morimoto-san's suggestion that the cap is just a placeholder and
   should be grown when needed. 18 is the exact width needed by the
   glymur-crd WSA Playback link.
 - patch 02: expand commit message to explain that V/I feedback never
   reaches userspace; the capture codec DAIs power up their SoundWire
   ports and feed the DSP via a codec-to-codec control link, and the
   per-direction SoundWire stream runtime is added by the next qcom sdw
   patch (addressing Pierre-Louis' review).
 - patch 08: drop const from wsa884x_tz_ops to match the
   thermal_tripless_zone_device_register() signature on configs where
   it is not const (kernel test robot).
 - patch 18: use div_s64() for the Q6 temperature conversion so the
   module builds on 32-bit arches without __divdi3 (kernel test robot).
 - DT patches 22-24: pick up Abel Vesa's Reviewed-by.
 - Rebased onto next-20261130; no other code changes.
 - there was a discussion with Pierre about introducing new
   multi-directional soundwire stream apis, I will send that framwork
   change as RFC for more discussions, I dont think we should block this
   series for that api to evolve.

Tool use: an LLM coding assistant (Claude Code with Claude Opus) was
used for some of the patches in this series, to debug the bring-up and
to draft the code and commit messages.

My wip trees (kernel, topology, ucm):

https://github.com/Srinivas-Kandagatla/linux/tree/glymur
https://github.com/Srinivas-Kandagatla/audioreach-topology/tree/glymur
https://github.com/Srinivas-Kandagatla/alsa-ucm-conf/tree/glymur

Ravi Hothi (11):
  ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
  ASoC: codecs: wsa884x: add VI sense capture DAI
  ASoC: codecs: wsa883x: add VI sense capture DAI
  ASoC: qcom: audioreach: run VI module in calibration mode with
    per-speaker events
  ASoC: qcom: q6apm-dai: add S32_LE format support
  ASoC: qcom: audioreach: cache VI calibration results per speaker
  ASoC: qcom: audioreach: add speaker protection calibration trigger
    infrastructure
  ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal
    mode
  ASoC: qcom: audioreach: send static cfg blobs to speaker protection
    modules
  ASoC: qcom: audioreach: add speaker protection mixer controls
  arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

Srinivas Kandagatla (13):
  ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
  ASoC: soc-pcm: add multi_direction_codecs link flag
  ASoC: soc-dai: export snd_soc_dai_stream_valid
  ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction
    links
  ASoC: codecs: wsa884x: register the die temperature as a thermal zone
  ASoC: qcom: audioreach: add control link support to graphs
  ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
  ASoC: qcom: audioreach: add live speaker temperature (T0) readback
  ASoC: qcom: audioreach: add speaker protection calibration state
    control
  ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE
    link
  ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker
    protection
  arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
  arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI
    feedback

 .../bindings/sound/qcom,wsa8840.yaml          |   5 +-
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 ++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |  20 +-
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  11 +-
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  18 +-
 include/sound/soc-dapm.h                      |   2 +
 include/sound/soc.h                           |   7 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  77 +-
 sound/soc/codecs/wsa884x.c                    | 165 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 819 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 105 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  42 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 313 +++++++
 sound/soc/qcom/sdw.c                          | 232 +++--
 sound/soc/qcom/x1e80100.c                     | 100 +++
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  32 +
 sound/soc/soc-pcm.c                           | 136 ++-
 23 files changed, 2150 insertions(+), 142 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
