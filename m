Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074489;
	b=aAPJHQOdUWOj8A1mym0G+MNHgOZKg40cdvlbEVArk9eGI8DFRXCdQDvRI/NK5FwXVILL
	 /zlp0IFe98Q4HvmIq+yoNd6nKWoqtPxqOchUF0CZ3KinnPwwb1/pYcvtnNblrXlrbNIuT
	 3Vf0bH43OHoScTS4bCWXvXPy0Epa15VVp6vjJfpvtYnUMlIfcEQqgl7Lj/MJo24ercuOv
	 WFkkDDbHAwq7epw9CX5hq+eDvenlufr4GssWFjlm1Y42Axr/zxzj61sksG+HyLrfpcpSv
	 lkbUkNkTxNRrNK9zWS5h46OOG1Zg8ssGGBXXOHJayY5UuDqbmKqzuoNUHkXPiPXus2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0+9ZQmc/OL0bZVXJehw1Zof4zx+L/bcbSTU36DKfA5c=;
	b=OqZs1zkPkXLBsfFFJFPsn4fmdMFGXOtY15SnkU0g/er91mBwV6E7LQWr4he0cPeGVTGB
	 fwljTMX+/OU4pMgZOFY0JIY1Fi5FaeveLlEL1HqFKx9r/X5XrdYteEzG7xAHmKx9Ysh1Z
	 ltiiRB2E7MccuyPdzAYMHBMq5mtpKtqLmRCqJY4OEt89DLFfH9GhJ8bf0edwoHddFuZ9E
	 TE5iLbgYTt4QA6qxvbJrYchBJtwq1TE8gHTyB7RB68+HoCoQuOC1X25f92zV9rOcj42Sq
	 Fl9bYaGZxbLANEzHAlJTrMfLV8q0akXsoM/gicvRGU8i48xZq+cBpwi/1WjZg/7kX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ayttPTeX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkRsC2MX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920E7606A33E
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920E7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ayttPTeX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkRsC2MX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQAwO3467233
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0+9ZQmc/OL0bZVXJehw1Zof4zx+L/bcbSTU36DKfA5c=; b=ayttPTeXd0YH6QRw
	mknFIIhxzCqRHq7R/x+z7rHeWTLiVBmg8JsH0AoSmWgSktR/kvjOxiFZciGf42+z
	x6jOPuH2oymFEufr7VJa6uIR8zNtyvmD3gNdVMxRJqrqyjXpvXE/LflvS8J4cBab
	V41Ii/ndgw/6LjNZdQzZnH0AApxMjIsiQA/FLxULvnFX2t2RCEcBLTuAw8n1c2Gn
	iJzuKQUW7tHL449xzTPezBK77FpHL7B9GMTjI00gHNe+Ml+CdTtPQm825BHs26Q/
	Wk50GdNNL/fRPcW4t1V1+tFrnq+OVcWJPm4yCZbk4D78A5BAAQklp18CWDsMtwCt
	WpTA4Q==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgrcrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:47 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5bbedcdafso502759c88.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074486; x=1796679286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+9ZQmc/OL0bZVXJehw1Zof4zx+L/bcbSTU36DKfA5c=;
        b=VkRsC2MXpAyK+sSfDJoYdQ3YGn3OItCLtJLZUlHptRZQyaeXPGDnk7mlY7Zl3MeGmT
         twFq2djTw4TNfMOVC1xX9O0CRkQ4+wyx+WszZEMO6zRMC0aeqNpgMo/H+wkq10jSZQ3I
         7jRvxOloAFnPh1zzrBOK81Ay1Y2OBpOlpijgV4QsvFwVTi7NM9DoKXv4Ff2EVQhH4lJ7
         82TWBWHK4StFPCgCi7yeSOOTGmN5tyu9J7hUo0Hg3Pjnh6DxyJXQ7RpJ4eUBWukMj55g
         HJtvMOUNx1MBbgt6dhLAb8YLxx8FSbqVbi6IVMj8whv8KLhd5ZliM15qzlvO3iICMgg7
         Uerg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074486; x=1796679286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+9ZQmc/OL0bZVXJehw1Zof4zx+L/bcbSTU36DKfA5c=;
        b=R2AH+8K3VVgTOqf+yYOTkNxN/dm7Yyp6sggmjzNoIlNIOs70q4dDRdlcHmhB5jZUI/
         +skqf0rmKy+kt4MolrPaYVjpNuTQ/ylCIhIrbaK+fYEQb2tZnvythi72BRQvmqcTZOyA
         D5Z65KQEgTVx7ne4SaINE/ZulOQuUCskVBMOOxDXwntn2cCK0C1bdluapbyIa62Y5eDq
         c6nAH5VBAeafqQOhBkR/KHiIl5sppWkUtnYpDifAub2yLW2EpgwhBVIfa4VsWGOP2js5
         a2VGMcA24bvro79462Gmot/sAzW/fKIrh9nzXN8Yv7xbTJ1Ac1t23GFKIgJNJ4AD2mIq
         SIEw==
X-Forwarded-Encrypted: i=1; AL+hErFK0aP5DiGpInMSTxaYDGKRpm+5XDa0dDRjC5i88hSGjCZQfrFh4fz2ZqSmC9bSGJvg4iFwNhOP38yCvQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8RgaFE7kG0xPjzph8D1pPNz1xnr+cHZzZamK72PQSWEhC+U/kI
	1p31KeSI+18dAeelnkscVYYyR6X3frBukivY4EC7JmEgkItq9Y12Lhz8M93+4F4pe2EAM9hLTJO
	uawkYd/kLmpxgDaFrSxdJ4M5mcvxlruGBPa78iG8gZT4DsyWt/5yJEaTRAQ3b9WtcAA==
X-Gm-Gg: AZFdTZdRca8SJaGq6+0bulK374k4zAbhE+WqIuHlDn0vGnxeX68Yh4CRy7eeYOeP8c1
	nPBgZFgl5iWaKMukswJmG7TvSMX7gl9ownsPitUPdrm+z0L5DxQIyyuZGJQUWMfR5FMpYehZ3k0
	ZQuYQghV9B/6tv9lMaQossfGA65HiakJoBACcjn4RWTrv4c5NBYUtUyzE1BuyoAYgGk1lNv5LOG
	O+V5AeiUatp0WlHpBuezNdvNIy2dAHxUygm0SY+iAZ7drSsppRo+P5ruoTCdxaZyigCgp4zG2Ob
	txXnqYKWzvKQrNsBN/Ta1EwrdNg9tkdkg3n4GketVN3SY1iXai657OzfqWK/Xvkfj5jm5dsc7tG
	3i8D9HLrsPHBn37oI54RsiTcZJ+OFUvxM7PtFMz9KIJezncxyH1PmNxgSzR1W3K8NbJAzEFnPVc
	viGDnTPc0CbA==
X-Received: by 2002:a05:7023:a41:b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b556894f1fmr35462793c88.16.1796074486270;
        Mon, 30 Nov 2026 13:34:46 -0800 (PST)
X-Received: by 2002:a05:7023:a41:b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b556894f1fmr35462764c88.16.1796074485675;
        Mon, 30 Nov 2026 13:34:45 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:45 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:59 +0530
Subject: [PATCH v8 4/9] ASoC: qcom: lpass-va-macro: Add shikra compatible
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
Message-Id: <20261201-add_shikra_support-v8-4-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=15646;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=khTLjztIgD6GqpNhS2FKO8Ne5n5ZxIR4yMfRNUbmoN4=;
 b=1uIB+UUJ4Y4QSx4U0bk0QrnWF4ImllbMkIpQFyNlk/8mjKQqrOPGU8ZOPaUZBhQhYf7W8hhiR
 RPQ3XTjrzBrC1wdT4DVIQnEvu4J/2/FNd1ylzd1gbV1wXHZNMG67M0t
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5GYf5hT6nlOv
 2eD9YHCcTgoJeTv/7akKNY6TI2/1CBodzMn0y2gIH5O19PiPKVlYEoPCY8Ntlk0B5ihg+w4oJ5Q
 2S+t+EWfwAJQHivLIicZPGZR97s9HawXfEpy4ienTfEksg7nDin2pu6CPRKMVxl7lwUmyaNTLc1
 Sp8uxtITV1FthXLGCGTmDa10biDsOj96mFRHLEVvlBYLFwGoj7/iGUpbufeJS8CrRX11AElKp/m
 MWpBb+GEznj0m4fALbl/KBQrrHn3MF508tQsRiZgxZnts1bWPyykq7K/ymNr9GEsJHygO0I+uRt
 7cV2JIu/EhJYxD8QnIsZm+9siDq+72hbAGKmgmg5fG4gprfv8/PHtWYQyR3LOH4r/JWKVrBctHz
 DQaZfBQHCS6pCkbLB3V+JDcgi3rxmWiGkadbRLvRsTQWre5BJRElM3vjwOBNCpwywcWld3Yvwcp
 aKgxkt9aVGFNifWWrEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX0ZHT0g+90sxR
 bk8x7QwqZ4bUKr6z55wfTLZlkBdnZlY2dgYL4V5L542+P9U9UGiLpK+KhIyW8G4jwx4aYrCZ2Gb
 EtZUNsWcRetbcUWLyhZywwbZ+NxBckY=
X-Proofpoint-GUID: IHJVZcbOIp7kZXGQK44iUpulIf8dDDLY
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0debf7 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=h1ge19E7uGdfSa27wvMA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: IHJVZcbOIp7kZXGQK44iUpulIf8dDDLY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Add shikra specific VA macro data and register programming needed by
the LPASS codec v4.0 implementation.

LPASS codec v4.0 extends the VA macro with four adaptive filter (ADPT)
blocks at 0x0800..0x09a4 and for shikra FS counter to be bypassed
before it is enabled.

Add the ADPT registers as a separate reg_default array and merge it with
the common va_defaults[] in probe(), the same way lpass-rx-macro and
lpass-tx-macro build their version specific register defaults, so that
the registers shared with the older layout are only listed once.

The ADPT register layout has to be chosen before the regmap exists, i.e.
before CDC_VA_TOP_CSR_CORE_ID_* can be read, so it comes from match data.
va_macro_set_lpass_codec_version() then checks that selection against the
version reported by the hardware and fails probe if the ADPT layout was
picked for a macro older than v4.0. A v4.0 macro without ADPT blocks
remains a valid configuration.

While here, sync the decimator input muxes a second time on MCLK enable.
regcache_mark_dirty() makes the following regcache_sync_region() skip
registers that still hold their reg_default value, which leaves the mux
registers unwritten after the macro has been power collapsed. The second
call, issued once the first has cleared that state, restores them. This
applies to every VA macro platform, not just shikra.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-va-macro.c | 226 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 220 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index eb8c07be92bb..399468ebea0b 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -4,6 +4,7 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/cleanup.h>
 #include <linux/init.h>
 #include <linux/io.h>
 #include <linux/module.h>
@@ -13,6 +14,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
 #include <sound/tlv.h>
@@ -25,6 +27,7 @@
 #define CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL	(0x0004)
 #define CDC_VA_FS_CONTROL_EN			BIT(0)
 #define CDC_VA_FS_COUNTER_CLR			BIT(1)
+#define CDC_VA_FS_CNT_BYPASS			BIT(7)
 #define CDC_VA_CLK_RST_CTRL_SWR_CONTROL		(0x0008)
 #define CDC_VA_SWR_RESET_MASK		BIT(1)
 #define CDC_VA_SWR_RESET_ENABLE		BIT(1)
@@ -155,7 +158,54 @@
 #define CDC_VA_TX3_TX_PATH_SEC5			(0x05A4)
 #define CDC_VA_TX3_TX_PATH_SEC6			(0x05A8)
 
+/* LPASS codec v4.0 adaptive filter (ADPT) blocks */
+#define CDC_VA_CDC_ADPT0_ADPT_CTRL		0x0800
+#define CDC_VA_ADPT_CTRL_EN_MASK		GENMASK(6, 0)
+#define CDC_VA_CDC_ADPT0_ADPT_GAIN_0		0x0804
+#define CDC_VA_CDC_ADPT0_ADPT_GAIN_1		0x0808
+#define CDC_VA_CDC_ADPT0_DH_FSM_CTRL		0x080c
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_0	0x0810
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_1	0x0814
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_2	0x0818
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_3	0x081c
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_4	0x0820
+#define CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_5	0x0824
+
+#define CDC_VA_CDC_ADPT1_ADPT_CTRL		0x0880
+#define CDC_VA_CDC_ADPT1_ADPT_GAIN_0		0x0884
+#define CDC_VA_CDC_ADPT1_ADPT_GAIN_1		0x0888
+#define CDC_VA_CDC_ADPT1_DH_FSM_CTRL		0x088c
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_0	0x0890
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_1	0x0894
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_2	0x0898
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_3	0x089c
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_4	0x08a0
+#define CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_5	0x08a4
+
+#define CDC_VA_CDC_ADPT2_ADPT_CTRL		0x0900
+#define CDC_VA_CDC_ADPT2_ADPT_GAIN_0		0x0904
+#define CDC_VA_CDC_ADPT2_ADPT_GAIN_1		0x0908
+#define CDC_VA_CDC_ADPT2_DH_FSM_CTRL		0x090c
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_0	0x0910
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_1	0x0914
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_2	0x0918
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_3	0x091c
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_4	0x0920
+#define CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_5	0x0924
+
+#define CDC_VA_CDC_ADPT3_ADPT_CTRL		0x0980
+#define CDC_VA_CDC_ADPT3_ADPT_GAIN_0		0x0984
+#define CDC_VA_CDC_ADPT3_ADPT_GAIN_1		0x0988
+#define CDC_VA_CDC_ADPT3_DH_FSM_CTRL		0x098c
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_0	0x0990
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_1	0x0994
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_2	0x0998
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_3	0x099c
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_4	0x09a0
+#define CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_5	0x09a4
+
 #define VA_MAX_OFFSET				(0x07A8)
+#define VA_4_0_MAX_OFFSET			0x09a4
 
 #define VA_MACRO_NUM_DECIMATORS 4
 #define VA_MACRO_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
@@ -209,7 +259,8 @@ struct va_macro {
 	u16 dmic_clk_div;
 	bool has_swr_master;
 	bool has_npl_clk;
-
+	bool fs_cnt_bypass;
+	bool has_adpt;
 	int dec_mode[VA_MACRO_NUM_DECIMATORS];
 	struct regmap *regmap;
 	struct clk *mclk;
@@ -235,6 +286,8 @@ struct va_macro {
 struct va_macro_data {
 	bool has_swr_master;
 	bool has_npl_clk;
+	bool fs_cnt_bypass;
+	bool has_adpt;
 	int version;
 };
 
@@ -396,6 +449,53 @@ static const struct reg_default va_defaults[] = {
 	{ CDC_VA_TX3_TX_PATH_SEC6, 0x00},
 };
 
+/*
+ * LPASS codec v4.0 adds the ADPT blocks on top of the common VA macro
+ * registers; probe() merges this table with va_defaults[].
+ */
+static const struct reg_default va_4_0_adpt_defaults[] = {
+	{ CDC_VA_CDC_ADPT0_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT0_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT0_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT0_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_5, 0x01},
+	{ CDC_VA_CDC_ADPT1_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT1_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT1_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT1_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_5, 0x01},
+	{ CDC_VA_CDC_ADPT2_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT2_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT2_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT2_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_5, 0x01},
+	{ CDC_VA_CDC_ADPT3_ADPT_CTRL, 0x51},
+	{ CDC_VA_CDC_ADPT3_ADPT_GAIN_0, 0x11},
+	{ CDC_VA_CDC_ADPT3_ADPT_GAIN_1, 0x01},
+	{ CDC_VA_CDC_ADPT3_DH_FSM_CTRL, 0x02},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_0, 0x77},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_1, 0x64},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_2, 0x00},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_3, 0x41},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_4, 0x04},
+	{ CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_5, 0x01},
+};
+
 static bool va_is_rw_register(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
@@ -469,6 +569,46 @@ static bool va_is_rw_register(struct device *dev, unsigned int reg)
 	case CDC_VA_TX3_TX_PATH_SEC4:
 	case CDC_VA_TX3_TX_PATH_SEC5:
 	case CDC_VA_TX3_TX_PATH_SEC6:
+	case CDC_VA_CDC_ADPT0_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT0_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT0_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT0_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT0_CUTOFF_FSM_CTRL_5:
+	case CDC_VA_CDC_ADPT1_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT1_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT1_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT1_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT1_CUTOFF_FSM_CTRL_5:
+	case CDC_VA_CDC_ADPT2_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT2_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT2_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT2_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT2_CUTOFF_FSM_CTRL_5:
+	case CDC_VA_CDC_ADPT3_ADPT_CTRL:
+	case CDC_VA_CDC_ADPT3_ADPT_GAIN_0:
+	case CDC_VA_CDC_ADPT3_ADPT_GAIN_1:
+	case CDC_VA_CDC_ADPT3_DH_FSM_CTRL:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_0:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_1:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_2:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_3:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_4:
+	case CDC_VA_CDC_ADPT3_CUTOFF_FSM_CTRL_5:
 		return true;
 	}
 
@@ -502,6 +642,13 @@ static const struct regmap_config va_regmap_config = {
 	.writeable_reg = va_is_rw_register,
 };
 
+static const struct va_macro_data shikra_va_data = {
+	.has_swr_master = true,
+	.has_npl_clk = true,
+	.fs_cnt_bypass = true,
+	.has_adpt = true,
+};
+
 static int va_clk_rsc_fs_gen_request(struct va_macro *va, bool enable)
 {
 	struct regmap *regmap = va->regmap;
@@ -514,6 +661,11 @@ static int va_clk_rsc_fs_gen_request(struct va_macro *va, bool enable)
 		regmap_update_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
 				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR,
 				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR);
+
+		if (va->fs_cnt_bypass)
+			regmap_set_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
+					CDC_VA_FS_CNT_BYPASS);
+
 		regmap_update_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
 				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR,
 				   CDC_VA_FS_CONTROL_EN);
@@ -542,7 +694,13 @@ static int va_macro_mclk_enable(struct va_macro *va, bool mclk_enable)
 	if (mclk_enable) {
 		va_clk_rsc_fs_gen_request(va, true);
 		regcache_mark_dirty(regmap);
-		regcache_sync_region(regmap, 0x0, VA_MAX_OFFSET);
+		regcache_sync_region(regmap, 0x0, regmap_get_max_register(regmap));
+		/*
+		 * Sync the decimator input muxes again to restore registers
+		 * skipped by no_sync_defaults when they hold reset values.
+		 */
+		regcache_sync_region(regmap, CDC_VA_INP_MUX_ADC_MUX0_CFG0,
+				     CDC_VA_INP_MUX_ADC_MUX3_CFG1);
 	} else {
 		va_clk_rsc_fs_gen_request(va, false);
 	}
@@ -788,6 +946,7 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 	unsigned int decimator;
 	u16 tx_vol_ctl_reg, dec_cfg_reg, hpf_gate_reg;
 	u16 tx_gain_ctl_reg;
+	u16 adpt_ctrl_reg;
 	u8 hpf_cut_off_freq;
 
 	struct va_macro *va = snd_soc_component_get_drvdata(comp);
@@ -802,6 +961,7 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 				VA_MACRO_TX_PATH_OFFSET * decimator;
 	tx_gain_ctl_reg = CDC_VA_TX0_TX_VOL_CTL +
 				VA_MACRO_TX_PATH_OFFSET * decimator;
+	adpt_ctrl_reg = CDC_VA_CDC_ADPT0_ADPT_CTRL + decimator * VA_MACRO_TX_PATH_OFFSET;
 
 	switch (event) {
 	case SND_SOC_DAPM_PRE_PMU:
@@ -811,6 +971,10 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 		/* Enable TX PGA Mute */
 		break;
 	case SND_SOC_DAPM_POST_PMU:
+		if (va->has_adpt)
+			snd_soc_component_update_bits(comp, adpt_ctrl_reg,
+						      CDC_VA_ADPT_CTRL_EN_MASK, 0x00);
+
 		/* Enable TX CLK */
 		snd_soc_component_update_bits(comp, tx_vol_ctl_reg,
 					      CDC_VA_TX_PATH_CLK_EN_MASK,
@@ -1558,6 +1722,14 @@ static int va_macro_set_lpass_codec_version(struct va_macro *va)
 		default:
 			break;
 		}
+	} else if (maj == 4) {
+		switch (min) {
+		case 0:
+			version = LPASS_CODEC_VERSION_4_0;
+			break;
+		default:
+			break;
+		}
 	}
 
 	if (version == LPASS_CODEC_VERSION_UNKNOWN) {
@@ -1566,6 +1738,18 @@ static int va_macro_set_lpass_codec_version(struct va_macro *va)
 		return -EOPNOTSUPP;
 	}
 
+	/*
+	 * The ADPT register layout was picked from match data before the regmap
+	 * existed, so check it against what the hardware reports. v4.0 without
+	 * ADPT blocks is a valid configuration, the reverse is not.
+	 */
+	if (va->has_adpt && version != LPASS_CODEC_VERSION_4_0) {
+		dev_err(va->dev,
+			"ADPT blocks are not available on VA Macro v%u.%u.%u\n",
+			maj, min, step);
+		return -ENODEV;
+	}
+
 	lpass_macro_set_codec_version(version);
 
 	dev_dbg(va->dev, "LPASS Codec Version %s\n", lpass_macro_get_codec_version_string(version));
@@ -1577,9 +1761,12 @@ static int va_macro_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	const struct va_macro_data *data;
+	struct reg_default *reg_defaults __free(kfree) = NULL;
+	struct regmap_config *reg_config __free(kfree) = NULL;
 	struct va_macro *va;
 	void __iomem *base;
 	u32 sample_rate = 0;
+	size_t def_count;
 	int ret;
 	int rpm_ret;
 
@@ -1588,6 +1775,7 @@ static int va_macro_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	va->dev = dev;
+	data = of_device_get_match_data(dev);
 
 	va->macro = devm_clk_get_optional(dev, "macro");
 	if (IS_ERR(va->macro))
@@ -1624,17 +1812,42 @@ static int va_macro_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	va->regmap = devm_regmap_init_mmio(dev, base,  &va_regmap_config);
-	if (IS_ERR(va->regmap)) {
-		ret = -EINVAL;
+	reg_config = kmemdup(&va_regmap_config, sizeof(*reg_config), GFP_KERNEL);
+	if (!reg_config) {
+		ret = -ENOMEM;
 		goto err;
 	}
 
+	if (data->has_adpt) {
+		def_count = ARRAY_SIZE(va_defaults) + ARRAY_SIZE(va_4_0_adpt_defaults);
+		reg_defaults = kmalloc_objs(*reg_defaults, def_count);
+		if (!reg_defaults) {
+			ret = -ENOMEM;
+			goto err;
+		}
+
+		memcpy(&reg_defaults[0], va_defaults, sizeof(va_defaults));
+		memcpy(&reg_defaults[ARRAY_SIZE(va_defaults)],
+		       va_4_0_adpt_defaults, sizeof(va_4_0_adpt_defaults));
+		regcache_sort_defaults(reg_defaults, def_count);
+
+		reg_config->max_register = VA_4_0_MAX_OFFSET;
+		reg_config->reg_defaults = reg_defaults;
+		reg_config->num_reg_defaults = def_count;
+	}
+
 	dev_set_drvdata(dev, va);
 
-	data = of_device_get_match_data(dev);
+	va->regmap = devm_regmap_init_mmio(dev, base, reg_config);
+	if (IS_ERR(va->regmap)) {
+		ret = -EINVAL;
+		goto err;
+	}
+
 	va->has_swr_master = data->has_swr_master;
 	va->has_npl_clk = data->has_npl_clk;
+	va->fs_cnt_bypass = data->fs_cnt_bypass;
+	va->has_adpt = data->has_adpt;
 
 	/* mclk rate */
 	ret = clk_set_rate(va->mclk, 2 * VA_MACRO_MCLK_FREQ);
@@ -1784,6 +1997,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
+	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, va_macro_dt_match);

-- 
2.34.1

