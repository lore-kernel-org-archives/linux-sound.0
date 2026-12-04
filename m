Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383885;
	b=MNw8psxXNT9qeQDGMb/rJ/bSppSZxg2qWcTA8mfnFHpqcatQci9hvTsU7I2Ddk8IkGB7
	 yDJZCkTiX2Fa9pA/tGSN62suhweKShV3zMZ0KbK68vO2kKekK8qfo67Kfb2DSFAqnUYD2
	 QpTrGT433Szflr8hO87xRUEA0DcmdGHqU0IkWsX1niqomtcEc3F0IkiIeZvgFQ38RwFAL
	 IlkNthnONNj2gtTrY7mpXYy1TX7Dj6SNDkkqvFYGXeRb4ywD45ox806+iAQBXOZYddGXQ
	 qsTr9wDhAcoz8axB/YZTEbe2wS4aiDuIQ0uAG1kpYHx/kAEY8OrLCgWKfjzfap5QMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dm/dlI4uguzAahSyJGOn/hdK1uonqge9/mI1TSqptx8=;
	b=mHOS2fSn9Va9m7ZyXN4E3TF9pLUlwYp721QQBNrW8R7tdz8Zo5kjBQhJyatqrJJMXqW2
	 8cFD/AB4tMFagS5oISePghCJOM41jDV/97REiqoCpMeCn8jeyKUE5GljfGJfDqiVsNhhu
	 p8pDAI2YPl73qixwnj8EpYeRp57MLQQVaVuUGwY4RZ24xlbUvyw7L975YaAbyALnTcHmo
	 ygkIFmayzjHL7/giOCsodDH8Q6QC2D/KbU9LYi60PinOWSDVhO4y8EqR5CSSBWuPC6N/t
	 aOxzvgIe7d6dd6GpomNiXgC0ler10pk4dR7j68rrzvW0GgyhgQ5dZVjtGVnmsihXQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hw3jd81N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=beYutouC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23707606A335
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23707606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hw3jd81N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=beYutouC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ2dB3559115
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Dm/dlI4uguzAahSyJGOn/hdK1uonqge9/mI
	1TSqptx8=; b=Hw3jd81NmHg/0+GZZCaAh3X3F22B4NUDHeaHNNyVODQaa2hS55/
	Y1xW1OjX//o6dgGqrbkRsc47ma/ERJNFidFBuJb8n8flfF9j5iMXQNxTEUtVt+r/
	swsq+geq6clMDCNp2M3kuylrbWxsnGopKCqZPLhPZUNr5wxtq0OTpzrofNo6CHk3
	QZTgzHdcJ5meTQdj2Y6PZ5gL3ZPm3s49Ol38W+bId2ljclLtYisKG0C0j5YQNTo2
	qTEb3SCpjKSbIUAI0y3PwgFNYelHECUNilnS4eleahrKNdJ/EIlB2Egyt+dnOUd7
	ot9KKSo5/siSmNSHEXvllq3O0uBuf8qDC8w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14au-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94960131b4eso142077285a.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383883; x=1796988683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dm/dlI4uguzAahSyJGOn/hdK1uonqge9/mI1TSqptx8=;
        b=beYutouCG1m5q8Bk7FkBRvKWsygxagOQlHfZegmzbEzX2qDPeS7Oav/iR/gMXJB79k
         W7ttAzcIvlSPULsSqHzJpnCjHc0A1gktCJu2MRjDrG/IEAUcqi61g6kNMNvgSa3zw7VT
         HDz56rmbTChnjXw+r8smhp/gL1Al6o8acBNW5Hv0ZfHuwvZdNuZaiNhVbHq9GV+rsBSe
         JyxruBjSTkZsNj6YFnaYTGHKhxg/nYTHPz23eIHY399vog6+f9I/pitw3BHcdQ1BXHvg
         1yupu22t9F3jvXt4g3CzltZJU3kAlG9D2wk/+htg85IGc0X0sZ6Zvjr4pEi9aZc7OrBB
         5S5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383883; x=1796988683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dm/dlI4uguzAahSyJGOn/hdK1uonqge9/mI1TSqptx8=;
        b=zZzX+VAAaJRMkj0L/UhUH0Sk9LKDc2aT3MekHQftpbpg3grFWGW5gepgCxiZtUQu+2
         fN2Miq4ons8wHpnn+eZ96x3i1HScbKIXMQ5DD1uTNcF5LwZIdXpGnLUYs4MSrzDXciQV
         kAGqDgY/KxJcVZKfs2dgWVY8HeMaBsPyPPgJlYuzpQyAO0qHbYeqWP2cjm+DQBSWslHk
         bvHQ6ked9/TRFCPgwN1wMXYsnGEpnJps+gNu9blfsh73tOED30jTwHv3fScfDbHepeWY
         T0+emM9+F8lVTQnw9ic0Zh1Z1feL/rc1Xc+xLG+VooZNjHjYUa89RLQFjZdwEnV7Qp9g
         yV/w==
X-Forwarded-Encrypted: i=1; AL+hErEn7+chXk9P5WF0qx3/8B0yV5R/SZ1HcJMEKyJFfnGrFLWIx4iTJo8Vf+LGhzRs3L99f9qzTi2KUbMk2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9pvfzCdeF7cPreeBo0BDHWsDO3qa/+/oLrOHa0FnwTf2O+UcPx
	APb27Lg6/jWBrLWmaQLqRYJ/fA/nm1je0lOEWi96NJ8jef34c12davgZqwL2xFqDQ90G36lpnib
	nrpGgqMgTe9b9WaWXxOJCvsDudXzTrqoI7oLa80zrrHmoSY1RPQefFinBVX+InE4/yQ==
X-Gm-Gg: AZFdTZdfUUda+CsXXKH629pq3aUJsd62+z+7Uj4uO4b4BhyPEyyUwj8vCHhbOX8qM7S
	Fi7g2ejanlWkdLWlOJqApnhHNNaHoWMpMGbKebLI0eID2zPike9lPZHo/rPhBQBxyvgU7sOkRo/
	pdMAQ/3MOuyp2DmQmFMSPHg0W/j0Ya1OTH7drg75LY++cKV38dguoXPHoILahpcmm358twowQcx
	UKYoFqRBfC8DHQvl0ECenW866/R95aVxXPvLHFC+yBn0h0sftgqq8yjCqrSwg+ei9OJqT822o4j
	JyL7pbl2iUC0/4RLdfOnxUVMcK7KhtDTc8IU0MIZN9H2DyLTx+JJlC97LJKZxytGsfoxNq4YJv3
	b/UrrB5ISu6b+i5u6ZzY+fLEJKigILCYgGoHL6j/Ep5lg2jACm3jzABBdNCQk5EBN
X-Received: by 2002:a05:620a:7118:b0:949:e399:dc04 with SMTP id af79cd13be357-94a8279ba32mr239063585a.27.1796383882832;
        Fri, 04 Dec 2026 03:31:22 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:949:e399:dc04 with SMTP id af79cd13be357-94a8279ba32mr239059585a.27.1796383882321;
        Fri, 04 Dec 2026 03:31:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:19 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Fri,  4 Dec 2026 11:30:36 +0000
Message-ID: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5LptSm0ht/50
 +iyuU3Xye1gg05kfMKUtJXhhqwj4hXhhCSGCnJX1MVDUdLxzhB5YAvK2YSuzRqzYE657l6GQm4e
 OCBaRmkjgXwd+E3yFR/2bagTOeXkJjZEtll1WAZKMyse57HAbpIsmjdBp3wuv5AdktdTm5HdtsE
 p1IfZ4+gk4onn2C7rlCP/EQnI380I0oPjYR866ihXU+3JdZ52U6nPfiHN2pt3GWXaRI7Pg6+aRa
 Cn+iuF1f4C/KX2j6RV7+t8hXxesMOTE6HEJ722kMH6VsV7TV0BCHDS4CVZuwbM4HqNzE/37I3ns
 mVWs3Hlh4zFBR8dlIGrcFDnhT7mAyBhIkI1Gze6yYy2aioGbLmWOf6ZCPCWndU27kmsb4dP1UWD
 vHmEwoEgxUbaiuaeKIl21lgTenzbUSbkOrTqbxpc0DbixiPreXhrkpmxK/zJxaTAuR6jP57MAVo
 bwdcsWMqtV8cyDA2UFA==
X-Proofpoint-ORIG-GUID: RA6hl1hfgjxZM-VRprYQCzZK0ZRTY2ay
X-Proofpoint-GUID: RA6hl1hfgjxZM-VRprYQCzZK0ZRTY2ay
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a48b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=NEAV23lmAAAA:8
 a=Q_n7VBErV7IiwWCwvmIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5f81gvUJK76T
 RjQvnxvO1ztVEQx24gIth7JbDVkUKUAPcMUrlcmkzggEqKMld3TrAT7slBo1xQkthKFoosUUdap
 0Z7i01GTAz9nExc1LBXDSgjK1Bl1xrg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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

Changes in v5 (addresses sashiko-bot feedback on v4):
 - rebased on sound for-next
 - patch 06: wsa884x_vi_hw_params always calls sdw_stream_add_slave,
   with num_ports=0 when VISENSE is not enabled, so the master always
   gets a VI slave entry for the stream.
 - patch 08: suppress the duplicate hwmon device from
   thermal_tripless_zone_device_register() with a no_hwmon
   thermal_zone_params, and gate wsa884x_get_temp() on hw_init under
   sp_lock (dropping the redundant check in wsa884x_tz_get_temp).
 - patch 13: tighten sp_operation_mode + watchdog ordering: watchdog
   also disarms the VI result, finish cancels the delayed work before
   writing the mode, and an exported audioreach_sp_shutdown() lets
   q6apm's module unload path release the watchdog work.
 - patch 14: snapshot sp_vi_r0t0_cfg into a local before
   q6apm_send_cmd_sync() so the mutex is dropped across the DSP call;
   pass sp_operation_mode through as an argument from the caller.
 - patch 18: audioreach_get_sp_vi_t0() returns -EAGAIN if any registered
   zone is unreadable, and the event handler only caches R0/T0 when the
   whole run succeeded, so a cold-boot zone failure cannot land a bogus
   T0.
 - patch 19: event handler guards against zero-length payloads and
   zeros last_state alongside r0_cali_q24 on first event; abort finishes
   calibration first before taking the mutex, and the duplicate finish
   call is removed.
 - patch 21: x1e80100_snd_init() registers the speaker thermal zones
   only after qcom_snd_wcd_jack_setup() succeeds.

Changes in v4:
 - patch 10: VI calibration event now scans every speaker, caches R0
   per channel and records the terminal states so patches 13/18/19 can
   expose status/R0T0 cleanly.
 - patches 13, 18, 19: new controls and triggers for calibration state,
   live T0 readback and arming a run.
 - DT patches 22-24: carry Reviewed-by from Abel Vesa.
 - Rebased onto next-20261201.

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
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   |  10 +-
 include/sound/soc-dapm.h                      |   2 +
 include/sound/soc.h                           |   8 +
 include/uapi/sound/snd_ar_tokens.h            |  13 +
 sound/soc/codecs/wsa883x.c                    |  77 +-
 sound/soc/codecs/wsa884x.c                    | 165 +++-
 sound/soc/qcom/qdsp6/audioreach.c             | 819 +++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h             | 106 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  16 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  42 +-
 sound/soc/qcom/qdsp6/q6apm.h                  |   1 +
 sound/soc/qcom/qdsp6/topology.c               | 313 +++++++
 sound/soc/qcom/sdw.c                          | 237 +++--
 sound/soc/qcom/x1e80100.c                     | 112 ++-
 sound/soc/soc-core.c                          |  20 +-
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-dapm.c                          |  32 +
 sound/soc/soc-pcm.c                           | 139 ++-
 23 files changed, 2163 insertions(+), 143 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst


base-commit: 92c8b08bb15f44e23aa616700a380293a3eb0c35
-- 
2.53.0

