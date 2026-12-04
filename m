Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383906;
	b=JnFYM+C3RhSqWT8MfWnXq8N0EC2r5Rmo9lVLU/AAiMoEhXpUSwDLgd3G07YN8GbGR3oD
	 Bm/cxizAaoAldZhGfomSEKUwhQTSfvL6Qg96sS8cD7Uk7Xa4eWzECXQRLdv1RB3X7GIr0
	 F92PUz6fhXqbxFZbNvQD+8U7mr/kBmFrXjtWRNnGrCgAm278kYlXJ0BXhyLoOLsmoGDvZ
	 oNfh8NwDKP3e4XxF1dctDHvT3YjSeTvTw0HJpAza5klc/fvh3p3wCOtV3Fvp6XfojHp8H
	 lcsW6zfEwUCmrEyxdECiDOByUYVHptaFkUuz4gvM6oaYkrMQietFiJRVRtf4c+hEzkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
	b=qVUKXkiHPJXC/syNfj93qDj15tI4vHCpoVob0EKoowvV37QCbl44zbzyPTGa8ga6lGpC
	 aqNbsT6xuirtsrh0oFsrk93dyaD4CvzVs4ORh8K0VFBRldluKz1mU/VAN9byWd1ek4gE+
	 1lIYrRqmt43ZGYmxwTV44dtIIldtNcBgEm36zcwpKet3jpOkAYuQN5n0MiurfnwakA/8C
	 Eqlfn0HdFssbTL/nyej0EMQG03XezHpExI62MPErO2u4YfNsfDRGYPLdXKZgHhFI3/MDH
	 Z2MSTj2P//ujW7Y3/z0eOiZW2bwg21ImQVtwAgdOkrLV3y/OAUEHF9noEW9r2KKxb8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpviDniY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453A6606A335
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453A6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpviDniY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIdpw2471565
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gDoTw0U0beL
	wxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=; b=HLDMsXgEg7e1Hr9AzuGy5TsolKZ
	Kkl7xgL1inPSxpMov0R3pm49OU1Nz6Q+BLRUm0gIZ73s0ieZPvviQThrhCNoaw1K
	OIIUD3BwdlkHc8MoD2C38+S+6Q34biiRimC2E3f8rt9VgzdecnWOhBhoI6Z3AM8l
	F6bH53g3TuRVbKWnjUBdDeTYIC4Iy9O2F2B2Lqt93SYCdR42iCt3QgdDO1aZu6SI
	MvxhtJFVIqEbaglpHewcL1c09OBtdhB8Ahq8phHUoacNuu+1IqZOuDI0211/hXmx
	R+hUf/ODclWTZbYC9fL/otQGivnsk8plgz3/2KUH+szYOtgOg6/U471BnfA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs481-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so117114685a.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383905; x=1796988705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=jpviDniYmgxYJY1rthqoM/JAwJnm8YV0ItQ9rC5nUFs6JzVROYxxoc87E2O+YeUdcH
         EXP3R3CyTcbggiKJoImCkdZYmOjKAM1iA7bXQQAftUpsyAEAxwOHyrUz419d1U1qH5+h
         hUZ7yVVMX2k3BGy7y77xr9wSnVeqrvdX1+r/apwBt9KXgyCVwLCtoLctRTjlArIkw0WQ
         EaEvHRDX9OHotro/tG+9Cyun5UDy9+l/2aJgPnRSVD9R1TMVK7er1uijg5ic3oRF1vJo
         T6776unvWRvSx43gsGWc2OjOeQEJrEfgHkDnJch/w/4eLCmPrR7RMknV36ie/0PDfcJJ
         /xRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383905; x=1796988705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=t8V8KNDtwYs3jH6kldwdQplxzQYsoDnMuZxkrjfiNYPOEgD3Ce6F/CiVOQyCtyDLSy
         ofpg1+S7No6vB5lIW2qScU/HxckQI2R20HgCoO2zfCCdffExqDZgIpKoDCTdhj8q3RCj
         mxu1dcw35TvmLwEA78O4jkXLM3dLYkYGHJ7kYJkY8AeJUiFjz4AMKNZLonfzdu4QQuUc
         oCQAk4QCesrbgQB/C0/3or/7adguOpjQR5piHSCA7l8F/n25dPsUbK4aO9mOSq5dPo0x
         t6KcRhwEFD6fr7DXG/0h1BXIBIs40PlqHv/Uufhyo6nwkyUfNPah4vPxkYMJoRToPbNg
         s3kw==
X-Forwarded-Encrypted: i=1; AL+hErFU6pjNHOpaE+NWVMSfRMTujC2lpAJsrhzl3Jud8wNdU4KY3nhgmzIR8Z3FXjde7L4+isgiEBcEHrL3Fw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9JR8YM8Y+N5IsswIpDMcTwzEsXJUAQQkiGww4keNFJFs6r9WuO
	YCxm4dDdtZqZw+ERM5XVFTfQ0QWIsn9/xbOlrFxJhdFx54gfO3XLdT7nwyEKQvSmvXgR6xjTWwj
	2AvR8Rfy9E0wR9t+1FtAVXHF0vt1ZuCxvgvn4kinGUqS7k1awphnegar/1Lc7PvAbjA==
X-Gm-Gg: AZFdTZfLfOP6ERW0fq/5Fp8LTm45DM7OiiJwCLzuQxCP3pvIdJoS7PmNUai5ltzOsKT
	ugzyX4SwiektKdUD1MSd64BaQL5KNHIxPK4LeU0X2yXwAIPHIWaoAOyeWBMNsDfz64lRwnu581p
	FCswTGV+RieCrMphRBs4Q2JRYe/he3R/4qBE6bkfiVT56tSswBice0qe9BF8zu+flk3Syz1sTTR
	9PaBOYBFSgmuTFCLxUFj9eVxz6Mgi0Q0W5p8Hxtca92Olw5l1TAJNfixY2d5TFLfxMyWotycCk0
	fWwtC8/3bb6DjuYkuiKavLYzak1KiGc0UMP5dMhAMMU8X6g+MBkL7c6X3+6dw3b/rGW6NZlNg4D
	ECIu77hmVquBfPT/uEBYVnKZesuEE0ySHp+4p9mYjRMtJxQPUUNmZ/coRZQ+8ixKs
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id af79cd13be357-94a827ee0ecmr246017285a.14.1796383904384;
        Fri, 04 Dec 2026 03:31:44 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id af79cd13be357-94a827ee0ecmr246012285a.14.1796383903693;
        Fri, 04 Dec 2026 03:31:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:42 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 14/24] ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal mode
Date: Fri,  4 Dec 2026 11:30:50 +0000
Message-ID: <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a4a1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Mwi3BovQvHUnjdVep3oA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: DheFPrLZb5eEzsvgffFUPjwoM5UoXpGv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXz1dAPvI2o3gq
 6fkxkS4lvinZLmFrp8PZGFyxBCDBu6dU38fU4cg+ycibG6BN863pcjyqp7HKvmya/iMCu+jPoIL
 9Xm7g5Ogx5yPtuUzlW5GsGRLMvkkg6BA6rBCe4XeFMEwiOzx9C7L51l5Nh4anW9nrG9dBJyMohr
 yvqz7huWzMRQ8tqhWbqPjIVlbimwXsLDyFusOUqCouuftt4+IO6U3ORVK1EAIs9rurVueN9lLhu
 552By/W+Veqb3cgTsGE6sad/wDCiFVrURV5HuAXikEbJOcgaby8Fwj3RLy2ybvsgnDGjiK6Avzq
 pMVTGClIeP6yYkFv+zaPpYYvP1PS4HRkBy6f90VZkOTrNMPsJhgBbV+nlD4mtbXdZAs4792a8Ap
 u/qMdAxrwqj1yJy4GrRkUleOMPKR0ERTQTPImXABbWkxkuA+ugOlgpSIjuiC2lsu/Q7NYflHgdP
 FNk9M9ySDWQsj43K7tQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwpoqGv0WzClP
 JObJ7omIAO1B2LDtQKRGS8UxYP2D5WoUhlSstlqXSx3Q9TZsFSkar7s453XAYmOoi+Y+7oG6hv3
 yFJR8ybgbkAAEkejpqsVmiworn8p4Fo=
X-Proofpoint-GUID: DheFPrLZb5eEzsvgffFUPjwoM5UoXpGv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 211 ++++++++++++++++++++++++++----
 sound/soc/qcom/qdsp6/audioreach.h |  21 +++
 sound/soc/qcom/qdsp6/q6apm.c      |   2 -
 3 files changed, 206 insertions(+), 28 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index be37681f467f..3555c97c2000 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -35,6 +35,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -285,6 +294,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1475,37 +1493,20 @@ u32 audioreach_get_sp_operation_mode(void)
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
 static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
 
-static void audioreach_sp_disarm_vi(void)
-{
-	guard(mutex)(&sp_vi_r0_lock);
-	sp_vi_r0.armed = false;
-}
-
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
-		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) ==
 	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
-		return;
-
-	audioreach_sp_disarm_vi();
-	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+		pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
 }
 
-/* Finish before writing the mode so a trigger racing in cannot be clobbered */
 static void audioreach_sp_finish_calibration(void)
 {
-	cancel_delayed_work_sync(&sp_cal_watchdog);
 	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	cancel_delayed_work(&sp_cal_watchdog);
 }
 
-/* Release the delayed work from the module on unload so the timer cannot fire */
-void audioreach_sp_shutdown(void)
-{
-	cancel_delayed_work_sync(&sp_cal_watchdog);
-}
-EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
-
 int audioreach_trigger_sp_calibration(void)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
@@ -1559,6 +1560,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1623,6 +1704,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
+	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	if (success) {
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+		sp_vi_r0t0_cfg.num_ch = num_ch;
+		for (i = 0; i < num_ch; i++)
+			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+	}
+
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 
 	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
@@ -1675,9 +1764,9 @@ static void audioreach_arm_vi_calibration(void)
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
-					    const struct audioreach_module_config *mcfg,
-					    u32 mode)
+					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = READ_ONCE(sp_operation_mode);
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1705,8 +1794,11 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		audioreach_arm_vi_calibration();
 
 		rc = audioreach_register_events(graph, module);
-		if (rc)
+		if (rc) {
+			audioreach_sp_finish_calibration();
+			audioreach_sp_disarm_vi();
 			return rc;
+		}
 	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
@@ -1767,6 +1859,73 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	kfree(pkt);
 
+	if (rc)
+		return rc;
+
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snap;
+		int r0t0_sz;
+
+		/* Snapshot the cache so q6apm_send_cmd_sync runs with no locks held */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snap = sp_vi_r0t0_cfg;
+
+		if (!snap.num_ch)
+			return 0;
+
+		if (snap.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snap.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snap.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = snap.num_ch;
+		for (i = 0; i < snap.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snap.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snap.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 snap.num_ch);
+		for (i = 0; i < snap.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snap.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snap.t0_cali_q6[i] / 64,
+				 abs((snap.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 }
 
@@ -1822,14 +1981,14 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   READ_ONCE(sp_operation_mode));
+		rc = audioreach_speaker_protection(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
-		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		rc = audioreach_speaker_protection_vi(graph, module, cfg,
+						      READ_ONCE(sp_operation_mode));
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9f1ef0a3e510..780d3df717d0 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1115,6 +1134,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 6494eb80f089..c410e2f6e6a3 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -950,8 +950,6 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
-	/* Release the SP calibration watchdog before the module goes away */
-	audioreach_sp_shutdown();
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
-- 
2.53.0

