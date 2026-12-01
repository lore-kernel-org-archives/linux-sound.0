Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129307;
	b=OQXWubDXOo7SfdjiCakr4sHW8FV5Bjykv1a2ns2J0WE/tf9AO2muriSem/2s2PMpPatB
	 fVnbFKT/BLeOBiLSKisznkZJOYssje5+bogfDIVjIKDZpmHE7pVX3PcdbDncQHd/KELdc
	 v5e3xDn6lvxIfPZcnfqGecv1ODHw1Jw54zh+gmGRlPHaCnQads6qVrxd8ej2VusWK+pRj
	 cCP+8a5KMVTH//98aJM54eZ7LP7+u8gkVZkYc2j8Ch3ksu14Cpl9HfYPCKngiDwXleWoH
	 mfe0sc42MHUdQbdoroOR7TY0U4GNfxougXuVEr/FtEymYb80pFOyeqyL5lHuk6l+dEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KETH4fO3OCkDGt3p0HEg0Hf1m/x8T8uf5QlO96KFSF4=;
	b=xfnsxGwBSG/EOmzAC0g/KNRbjjsXVuMZ3HkUrAyeMLeBT4HqGBmwc+V0linGCdu02HHo
	 dosrS9n6lDL4ywj5o5Pek/2iphWW4rE8xU5oruJx8BCaJ3EaVGu8tUoKMDun17f87WMZZ
	 jbq8aj1R87v1qFeCF5CdM7vmsr3OIt+J3cPmp0pWwptOav8c43/zOX8SKr68S5nIdOiA6
	 IvcPat7+HPZN3fKiaaXfNrt77lGxEZ4KdoMD83M+0epCAZOKXbZ4W35BVDE96kQ5q/Q9f
	 4uHWnOr41VMR1fFEp/RUEhrSp1dtRduwI8NHnoJLyCEV5nec00r0QX7Uy5AtV099YdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W5KJhHdI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ezUEqAko;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5325F60A5BD3
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5325F60A5BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W5KJhHdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ezUEqAko
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQfrR1379262
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KETH4fO3OCk
	DGt3p0HEg0Hf1m/x8T8uf5QlO96KFSF4=; b=W5KJhHdILSmqss85J1Q6SYK6Yr6
	R83DpfzIvfMOUt8PKECfhzlcHopvpK/FwJpk7KGu8QA9pQmrbLnf3mQv0EQXRa2s
	oyBJaqFJ9vTB6S4rhGow85AIot4r5CHBleEL7YEmlM19MOqU6o0crSOJjeQyJosw
	ATZFXvvo/jjdmLVopbAvyT8X968j3dX+zi8zvhvkxwYSw1SWx6eO9ug5St1t+b1U
	oUe+WNuCbx4gMyN933/aS2KwszohtQEDO2Vy6o0uL5unK6lNukTroeCWjF+RlGbT
	88C7oOTz0Ta9wHZ55zcHwJEVJSdWNUcB1RxFt1Fc8Jdb7XQyD+AGFLO6N2w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so2828126585a.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129304; x=1796734104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KETH4fO3OCkDGt3p0HEg0Hf1m/x8T8uf5QlO96KFSF4=;
        b=ezUEqAkoMy1/9T/rI28VHFMWkVfMLTtFsAAzZumQA4Ll0dvu5UiGcf6lozyW+rtslJ
         7GJ62+qTLcT8mHRFwnrGY0PZzIrfp9FD7Wvbi6mDL7fxBJJLXmWbV0aLMEIMYGKVr6Ux
         sp3qxnvuqdq7fBFjB8AUDMRiP06FHtxDCmO49jD+VOd71cSlFtC190mRVgYk9ZubHtCL
         /uabxwq3AsJli3hxMcGOIFMTDYXbZKHU9PTp8/F+cYAOqISj5MJeStbfbPUmClfMi/K8
         Jm+5x86NuZ17Cf6M18Td5fEoK40AVrTlai0ickUVygIuu/rcOoC35BY2U8YkNU08rT/T
         okEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129304; x=1796734104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KETH4fO3OCkDGt3p0HEg0Hf1m/x8T8uf5QlO96KFSF4=;
        b=DWrwxiYJyN7dtVpA1ORdfMDThWO9XM5+0pIqXJ3PZABncp5rWm8ChAdo+jeDAbuJjf
         5gkXEgzJFZil+uuoPTSSEtrYVgM+wTVc03DssS2zFj+eXLm5rtMEDoID3V+fTNNlI0Dv
         gphxHgRo5vg7F70Il4v61uTcqIJQhPT7aMs2LunyvvzW0PQJaIJq8sie+tIgAXwhUOCa
         c5UrVyTlcjFyGpIv15bu4eXzTXJbL3rnrY9H2LI6cm19zwxGAG+VGw6JTCmBbMEoVpf+
         z1czx4eiCkWltUxwdRplKhXuGZznIXXndDqGaUOzYXk6Rx0Xzb1j5qGeOwXSck8tP9B/
         Cy/Q==
X-Forwarded-Encrypted: i=1; AL+hErGC8QU5mEGjoPrhDtEhOlJa3V5G6Ugc1KBXyZLBGeLkg46NNhhjoAJuFsK2Z5oIPalR/QE2AI+NzOdYsw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7MoAqVyBfCHe1lsfXB0tqdZBjm49VjryJYkEplhHTz7xMPbp8
	elAOLgaJMKfIHjHWqHjEd1Numl0IaL4/yf/fVzczWgmqmquRZYl9RJ0V3tXwpYj8UbjbReC/gUj
	+y1FldFzJb+C3ykl4kbC32eUXsmk2FUj0S3HxJj8OTHrF1s1K2cMiFU6iNkYT7bR6og==
X-Gm-Gg: AZFdTZfk9JF5A1pN4FhxvsX16Z3ttGK+goLLzEbCiD35qoPBEIuD81cfXicfpTJ2w1A
	Ym3mB2GM3mvzAGZYKX44hHin9Y+qHi82eK3e9ompLH/zG08xTv1J4K60dpLStfK619zTqp/775P
	cfOGiYMgfGH4Uj9t54GGQHahFwlcub/kBC52mP+Ee/asfydwnA+RfnCXVKXqJjKjYPMYimWQKwh
	/0vqsamZiUbktqwqEB7ddWkdUS8hLQdkB1FH/ClP0KfByiFRGzDv9uAIHMCm3VPblcyyecnIp1F
	tZ/fkPfYA1qyYrXqDc0FG+5MOQTpm6ZoqkTPW65v4glKcANUcbViZHX2XMk8tl6ZJ7S2u/iDxHI
	L9FMHtBwE0/tQ4l6LSG2v+iMw3qtRnbIEnzUO74Pck8GkFmC8F8tSEonhrmiS3Gfm
X-Received: by 2002:a05:620a:4408:b0:949:9cf0:bae5 with SMTP id af79cd13be357-949bab3d2f2mr6841779885a.69.1796129304374;
        Tue, 01 Dec 2026 04:48:24 -0800 (PST)
X-Received: by 2002:a05:620a:4408:b0:949:9cf0:bae5 with SMTP id af79cd13be357-949bab3d2f2mr6841773685a.69.1796129303816;
        Tue, 01 Dec 2026 04:48:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:23 -0800 (PST)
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
Subject: [PATCH v4 12/24] ASoC: qcom: audioreach: cache VI calibration results per speaker
Date: Tue,  1 Dec 2026 12:47:41 +0000
Message-ID: <20261201124753.196748-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec219 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzm3xFeULNnBw
 4AuOY5t5tswCIIsEGRVwhNMh1ZDG30yVnvGRyATzaY47RnmnP7luJbNkUQXio/ixklFOs6PqYCc
 qFmZF/MNeQxOYCzkAq0PodhsNh27ooU=
X-Proofpoint-GUID: 5NujLsHxXCaSsQ1b89lZ9veFTh0XnmQO
X-Proofpoint-ORIG-GUID: 5NujLsHxXCaSsQ1b89lZ9veFTh0XnmQO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2/ehYLxI0XUl
 c00e8GxykTe7Q6ZagYuazJrVVNUi3Jbn3LiaKUi2ArQhlvOI136cJG9rNahJ7mTFCiUR/T7KJPT
 tcpjUvj790GrGca/fGL67TI7OoYjM4jPAeE4tsrAQ46e8TQtV7DtYz2jhPHLlFASNfUsbIfx7Ii
 vdPbfsH3ecF36mIsGo8RenQdrXz6A2qR7ync5rpq0ZjHthJd41TWv+UTENY4fjtO4NX/gWsAM64
 DHA+lW5G6h197NiAH68LjNzJs6gRSTNGKyEP/cSqqPLAqCcXxXTT25Ej72o40tnjEg9jc7WDdQo
 B93bOk7Bl5qht5ZzTqHY3OiWSowx5O0HMLEoH1boKVPGM3hCT8ZlT7mdb9iaK3lQB+6vXsuWIe6
 Vg8mzvQtT7YfG1tNA0wDNHTptCgb4KJmDTlYV3HBHySV1fTagdyRioDJahpPh3W7qNu+p7AxTDA
 pLd+Uo4SxUCt9XcAtUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI module reports EVENT_ID_VI_PER_SPKR_CALIBRATION every frame for
the whole run, which lets the earlier simple handler flood the log and
drop the measured resistance.

Keep a per-speaker cache (R0 and seen-states bitmap) protected by a
mutex, log each state once per speaker, and record the measured R0
once every speaker has reached a terminal state. Log R0 for a
successful speaker at info level and for a failed one as out of range.

The cache carries an explicit "armed" flag that is set at the start
of each configure of the VI module. The first event of a run clears
the previous result, so a graph prepared and stopped before the DSP
reports -- for example a sound server probing the PCM after a
calibration -- does not wipe a successful result. Turn the
pre-existing state names into an sp_vi_cali_state_name() helper and
add a Q24 formatter for the log output.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 134 +++++++++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index aea482270c26..c48ba63448db 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,25 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1436,16 +1456,112 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+static bool sp_vi_cali_state_is_failure(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_FAILED ||
+	       state == VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT;
+}
+
+static bool sp_vi_cali_state_is_terminal(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_SUCCESS ||
+	       sp_vi_cali_state_is_failure(state);
+}
+
+#define SP_VI_CALI_UNKNOWN_STATE_BIT	(VI_CALIBRATION_STATE_LOW_VI + 1)
+
+static const char *sp_vi_cali_state_name(u32 state)
+{
+	static const char * const names[] = {
+		[VI_CALIBRATION_STATE_INCORRECT_OP_MODE] = "not in calibration mode",
+		[VI_CALIBRATION_STATE_INACTIVE]		= "inactive",
+		[VI_CALIBRATION_STATE_WARMUP]		= "warming up",
+		[VI_CALIBRATION_STATE_INPROGRESS]	= "in progress",
+		[VI_CALIBRATION_STATE_SUCCESS]		= "success",
+		[VI_CALIBRATION_STATE_FAILED]		= "failed, R0/T0 out of range",
+		[VI_CALIBRATION_STATE_WAIT_FOR_VI]	= "waiting for V/I",
+		[VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT] = "failed, timed out waiting for V/I",
+		[VI_CALIBRATION_STATE_LOW_VI]		= "V/I level too low",
+	};
+
+	if (state >= ARRAY_SIZE(names) || !names[state])
+		return "unknown";
+
+	return names[state];
+}
+
+static int sp_vi_q24_to_int_frac(s32 val, int *frac)
+{
+	*frac = (int)(((s64)(val & 0xffffff) * 1000) >> 24);
+
+	return val >> 24;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	bool decisive = true;
+	bool success = true;
 	unsigned int i;
+	u32 bit;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	/* First event of this run: drop the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+		sp_vi_r0.state = SP_VI_CALI_RUNNING;
+		sp_vi_r0.num_ch = 0;
+		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+		if (sp_vi_cali_state_is_failure(state))
+			success = false;
+		else if (!sp_vi_cali_state_is_terminal(state))
+			decisive = false;
+
+		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+		if (!(sp_vi_r0.seen_states[i] & bit)) {
+			sp_vi_r0.seen_states[i] |= bit;
+			dev_info(dev, "VI calibration channel %u: %s\n",
+				 i, sp_vi_cali_state_name(state));
+		}
+	}
+
+	if (!decisive)
+		return;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+	sp_vi_r0.num_ch = num_ch;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+						       &r0_frac);
+			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+				 i, r0_int, r0_frac);
+			continue;
+		}
+		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+			continue;
+
+		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+
+		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+	}
+
+	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
@@ -1485,6 +1601,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
 	return rc;
 }
 
+static void audioreach_arm_vi_calibration(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+
+	sp_vi_r0.armed = true;
+	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1512,6 +1636,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

