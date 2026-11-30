Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025236;
	b=xfGGwKMWsJul6o8dUKNQAi7ef1qHGZgUAbSpqUA+mmc0v1HLLatWkmnmVEjICMA+iqaT
	 7BmMmFzn8s2phYcmEC0ZjtQ5t12we03e2jFWHeCcGqnsRgTku3nXN6qRAcuNIMvvepbm3
	 tDxGSghCmyNqR6ayacEUnPCpFv5hfydq8MV8vRQtv3sXVdzJikviEOq0XRkIQTCjAPzFG
	 P0npOd5sIkD397w3edJ/tWAkz8ZJKhtsfKMERdbWQTSFXvsM1ml7y6HfK5cskihrnE1pv
	 QGC0xlkPQf3BgJDM6IswxGPXS1RM8aBRnyKyZ0FQLWbbih/MPCffAMgKPsxGasV83Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
	b=JxZNcOs6wvf+NCiml6ZF+F5mT5yWSqKHG/XFNq+UKjbrFn5rFV8oKInTYPTouUynu6v6
	 EcIgjZqLj1XhUaQZPRaNWZwTZLuDv7glS0QuXzP7oE4F+qB9LF7+DTpNjbvVp7InLn6VZ
	 lRUuBcqJQtY0l9aD5F73/aEGOSuk31YPZk/PIWp16ru5g2YchFLbIva+g0Qud6CSD4/iW
	 eJ4ylG1Y1iFTiZC4Mf8Di0JkyVGSzGEvgSgG1NVRppWBPsEJMnnQEwSkHDpCn0aOIWo3j
	 d3+Wm3gk0VpUs76Yg0uA2QhDUMIC1UzluayX4rKJl6prsSj5l+0zYtYqlASvNQuMRJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dpq4D97v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aytgav0O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF98606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF98606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dpq4D97v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aytgav0O
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7b4ET1462401
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cdXqh7/u7KN
	rxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=; b=Dpq4D97vPVC/kv2FPEC3muMEVQ3
	VK/jwbituWj/SbjhaXpmbIeLgE211rNxh9+lJWUKUwkao2SK+kzjjcWS3UvflTUK
	E5DWD+nLjMsBxfFVrVmV0aLF0z6cIPmQJOUksmo2su//VYJFm6Fcx9aRS8GGZsuN
	xWB12oYsePyAoCxfV++0gvgd0UZjztijJvYnwomVWOc+NvbB7yIdB7NDVkoxQTpe
	GFnpa1A+6G6FQes0um8VPiYzkrpWOqhQRgNRt05O01yMLnziJWF6bgzJogOINcK4
	4TXVkNGKjcijYrwqNsIlPdvtucCLALKqC4y4MqiS+3KkTt0Bmy2gxTQGF5Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfr1xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so9698412eec.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025233; x=1796630033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
        b=aytgav0OVugxOaoP1M8WiLQp8Jmu46KACxTytBy9VTVgbjkPj8bl9EMDEgl+weFsyw
         ut/1OnR/rTjE1Tti63jO7OqpHlBvLPs5rWk2dYIUkOn6r+cIPJZxpVjvee2BD9tKUizb
         EFSOK/B9E4Pvu7dNs7MiLyRzshVEfDzSqdzMggXs6rt6Yg18ItmH+djs40xozDml+dtT
         tX4ANTOCVYRUu/QyvBUc65DDYglZJZ9GCP4jP2pHAkNtRaAM7dR43mhIy+v3luauWrTf
         3HWmOGC8nAJnLfe9j2yzNUf6oci7EXa2oNGQ7OYhmxBPpASfhtpMbqV5nNKszZsix5D3
         QwNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025233; x=1796630033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
        b=oOtYsgdjIWN4Oa3xUGDjfSPy5GXPgqC9vq3VIS/w1woB9r/XVoggh3+2wKTbn/ouM9
         IqLkUeQtlHAJW4IO7QNVuGhqTxBnDdmqjs5tJlKWs9tux568ljqVN5NjQTQFpanf762L
         AW7wN0h/5TpKQ6Jzz7BGXhTutSOVbZad/tKPc2HceT+aUy6FFilBOCH6Cs0fYm9Q4F7B
         fT7BexocBIYYpkRjadMuXVtQ7M7wfHn1PQ0sgmEitSgQB+adJzfz7wX5sJkstaX5TjRk
         QEvXisO0QCavxz/426S+X2uSsnfrxxu0BmJ//ksXsLvM4iU7B+n+aZvSCqsQAoau9E2f
         lUOg==
X-Forwarded-Encrypted: i=1; AL+hErGWBFu98moKG8Vn5kgxqL/tO+YrMLsg/+IqraUl7O/gtpMZ7cwJNI7kQckWVus+rlbwVMc5znf6+aW46Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1nH4Yn8ugmRorGT4jUnwhgFfW9q6SM+yj7nF4SsflXZ7lpq6c
	m1w+gA318vnBkOyAT446LYfcKE7Iuxj7Dc904021akAV/2jE09dW3JPhEfQH7n2NHoqONsaAcz2
	qL6/JZ+TQaQGVhNAgzhg4wK1Q2lDkJj/LE+GAJ6+yj/xEzXrP0m3tmSG7r1Q0MzWE7w==
X-Gm-Gg: AZFdTZexDE5Zm72jIjHEKG4hBJMifcKxEUFBf2+cVHBW33EdBZ2U9mC6SjIfOZ1GnZj
	loMplp38tpVZB3/mJxWCFs3NuH9g/P1q/GZybuVg/fv+/Gfy4WmWuxHCyav6VF5kfVCfD+C/Szd
	vrTzs98ScKhjWfsENIQezkYOF5TLvx3S9qf22kX25wCtvYN8wv7KZzmYGnmgwuACHR9mVB7IS6k
	Kgh7uHMpDpLf4tU+lfN8c0VgjiDKqznqWzXZWwa8DsYKSKixXgxLF4ZTgh6H4dLpkcpzjAUPwxq
	zFiwWUVMFclKehuq/2nMJEVvFitqGHTUolBrjy+w5S/z6vzI+B1WpPsFoaIqVhtkimzWOubfzvj
	Cg9L1CQtMwy6OoM8FZ5n3qpzRbV62SUOsyS0UmfsIs8fmcB+B4A/KUYj7AtO6HWgBrY7L9MQ94s
	EMNLkRIr/2i4t7nyfvnPjyMs8xGytSm3JK
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr33282460eec.28.1796025233339;
        Sun, 29 Nov 2026 23:53:53 -0800 (PST)
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr33282438eec.28.1796025232805;
        Sun, 29 Nov 2026 23:53:52 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm19865156eec.4.2026.11.29.23.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:53:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
Date: Mon, 30 Nov 2026 15:53:32 +0800
Message-ID: <20261130075333.43354-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX4b0KV05gUkSS
 CENYpefnQqEFXjB/bH5frfXDE2ONOszlLF2ld6rYuhntH+uxBgshplP3ID4R6OaQ8THvV50sgwa
 Nbh23tFU/2N8/w7taptEb+j9xQrQr1w=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d2b92 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ZRQYKWXtZuY-NXeCwRUA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: s2_2B5vEzfm_RbxqtEuivurHhFtTGh1X
X-Proofpoint-GUID: s2_2B5vEzfm_RbxqtEuivurHhFtTGh1X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX+iVvUXwn3GTw
 oiRf5Shb4NmTYWxpQv1ZK/nG8TXf7VlG5pcJGUO2yL916D636i7tZ8jdnqd3o5TJc7SAqvG1N35
 Sa79oChDXOLlYOYUucs2vjPJvh3G1FwkogR73eGY2ZgeeriIewGPbFpPVGeDUGRa/wv2j3NprGW
 xEUsC96/A3R9TuM91BQVYGHQX7Zy4l+9IcBJcf76nwt+Go/azXT0r5l9rF3uKiJEkzju7RS6D83
 m01fwudks/6yRDpwNjuOqX+hRm+4QV8eETRKACjFgfo0p5Idt6ObZDPIYXVUjmXnYoj8GGNL776
 UQvGXXG8Zs6g879QxPKP2U2BSq04tOgoY6TzqKMH++rLBNEsyrZowtsS3+jCf3IPHhw5YzQgY9J
 120JECg8Z+5CdP67ws91Ja1o9hMIbKI57GtH1CU2tCzSKjIvJdJ3EMLQGvNmPkg9mR88PG3NYl2
 o6r8mkr10dorNpIgNDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031

The DSP forgets all clock requests and votes when it stops. A consumer
that still holds a clock prepared across a DSP restart then holds a
clock that the DSP no longer provides, and its later unprepare releases
a request the DSP never saw.

Track which clocks are prepared, and add q6dsp_clock_dsp_down() and
q6dsp_clock_dsp_up() for the DSP service driver to call when the DSP
goes away and comes back. dsp_down() marks the prepared clocks as lost.
dsp_up() requests them again at their current rate, or votes for them
again. Unpreparing a lost clock skips the release, since the DSP holds
nothing for it.

Fold the prepare/unprepare ops of rate and vote clocks into one pair,
so both kinds share the request/release helpers used by the restore
path. A mutex serializes prepare/unprepare against dsp_down/up.

This patch does not change behaviour on its own: no driver calls the
new functions yet.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++++++----
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
 2 files changed, 123 insertions(+), 26 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
index c3628f90fdb2..0fa4be64489b 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/platform_device.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/slab.h>
 #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
@@ -22,6 +23,10 @@ struct q6dsp_clk {
 	int attributes;
 	int rate;
 	uint32_t handle;
+	bool vote;
+	bool prepared;
+	/* Still prepared, but dropped by the DSP when it stopped */
+	bool lost;
 	struct clk_hw hw;
 };
 
@@ -29,17 +34,45 @@ struct q6dsp_clk {
 
 struct q6dsp_cc {
 	struct device *dev;
+	/* Serializes clock requests against DSP down/up */
+	struct mutex lock;
 	struct q6dsp_clk *clks[Q6DSP_MAX_CLK_ID];
 	const struct q6dsp_clk_desc *desc;
 };
 
+static int q6dsp_clk_request(struct q6dsp_cc *cc, struct q6dsp_clk *clk)
+{
+	if (clk->vote)
+		return cc->desc->lpass_vote_clk(clk->dev, clk->q6dsp_clk_id,
+						clk_hw_get_name(&clk->hw),
+						&clk->handle);
+
+	return cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
+				       Q6DSP_LPASS_CLK_ROOT_DEFAULT, clk->rate);
+}
+
+static void q6dsp_clk_release(struct q6dsp_cc *cc, struct q6dsp_clk *clk)
+{
+	if (clk->vote)
+		cc->desc->lpass_unvote_clk(clk->dev, clk->q6dsp_clk_id, clk->handle);
+	else
+		cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
+					Q6DSP_LPASS_CLK_ROOT_DEFAULT, 0);
+}
+
 static int clk_q6dsp_prepare(struct clk_hw *hw)
 {
 	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
 	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
+	int ret;
 
-	return cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
-				     Q6DSP_LPASS_CLK_ROOT_DEFAULT, clk->rate);
+	guard(mutex)(&cc->lock);
+
+	ret = q6dsp_clk_request(cc, clk);
+	if (!ret)
+		clk->prepared = true;
+
+	return ret;
 }
 
 static void clk_q6dsp_unprepare(struct clk_hw *hw)
@@ -47,8 +80,14 @@ static void clk_q6dsp_unprepare(struct clk_hw *hw)
 	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
 	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
 
-	cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
-			      Q6DSP_LPASS_CLK_ROOT_DEFAULT, 0);
+	guard(mutex)(&cc->lock);
+
+	/* A lost clock is not held by the DSP, so there is nothing to release */
+	if (!clk->lost)
+		q6dsp_clk_release(cc, clk);
+
+	clk->prepared = false;
+	clk->lost = false;
 }
 
 static int clk_q6dsp_set_rate(struct clk_hw *hw, unsigned long rate,
@@ -83,26 +122,9 @@ static const struct clk_ops clk_q6dsp_ops = {
 	.recalc_rate	= clk_q6dsp_recalc_rate,
 };
 
-static int clk_vote_q6dsp_block(struct clk_hw *hw)
-{
-	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
-	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
-
-	return cc->desc->lpass_vote_clk(clk->dev, clk->q6dsp_clk_id,
-				  clk_hw_get_name(&clk->hw), &clk->handle);
-}
-
-static void clk_unvote_q6dsp_block(struct clk_hw *hw)
-{
-	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
-	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
-
-	cc->desc->lpass_unvote_clk(clk->dev, clk->q6dsp_clk_id, clk->handle);
-}
-
 static const struct clk_ops clk_vote_q6dsp_ops = {
-	.prepare	= clk_vote_q6dsp_block,
-	.unprepare	= clk_unvote_q6dsp_block,
+	.prepare	= clk_q6dsp_prepare,
+	.unprepare	= clk_q6dsp_unprepare,
 };
 
 
@@ -146,6 +168,10 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 	cc->dev = dev;
 	q6dsp_clks = desc->clks;
 
+	ret = devm_mutex_init(dev, &cc->lock);
+	if (ret)
+		return ret;
+
 	/*
 	 * The clk ops look up cc through the driver data, so set it before
 	 * any of the clocks can be prepared.
@@ -166,12 +192,13 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 		clk->dev = dev;
 		clk->q6dsp_clk_id = q6dsp_clks[i].q6dsp_clk_id;
 		clk->rate = q6dsp_clks[i].rate;
+		clk->vote = !clk->rate;
 		clk->hw.init = &init;
 
-		if (clk->rate)
-			init.ops = &clk_q6dsp_ops;
-		else
+		if (clk->vote)
 			init.ops = &clk_vote_q6dsp_ops;
+		else
+			init.ops = &clk_q6dsp_ops;
 
 		cc->clks[id] = clk;
 
@@ -183,3 +210,71 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 	return devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
 }
 EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
+
+/**
+ * q6dsp_clock_dsp_down() - Mark the clocks dropped by a stopped DSP
+ * @dev: clock controller device
+ *
+ * The DSP forgets all clock requests when it stops. Remember the clocks that
+ * consumers still hold prepared, so q6dsp_clock_dsp_up() can request them
+ * again once the DSP is back.
+ */
+void q6dsp_clock_dsp_down(struct device *dev)
+{
+	struct q6dsp_cc *cc;
+	int i;
+
+	guard(device)(dev);
+
+	cc = dev_get_drvdata(dev);
+	if (!cc)
+		return;
+
+	guard(mutex)(&cc->lock);
+
+	for (i = 0; i < Q6DSP_MAX_CLK_ID; i++) {
+		struct q6dsp_clk *clk = cc->clks[i];
+
+		if (clk && clk->prepared)
+			clk->lost = true;
+	}
+}
+EXPORT_SYMBOL_GPL(q6dsp_clock_dsp_down);
+
+/**
+ * q6dsp_clock_dsp_up() - Restore the clocks dropped by a stopped DSP
+ * @dev: clock controller device
+ *
+ * Request again, at their current rate, the clocks that were still prepared
+ * when the DSP stopped.
+ */
+void q6dsp_clock_dsp_up(struct device *dev)
+{
+	struct q6dsp_cc *cc;
+	int i, ret;
+
+	guard(device)(dev);
+
+	cc = dev_get_drvdata(dev);
+	if (!cc)
+		return;
+
+	guard(mutex)(&cc->lock);
+
+	for (i = 0; i < Q6DSP_MAX_CLK_ID; i++) {
+		struct q6dsp_clk *clk = cc->clks[i];
+
+		if (!clk || !clk->lost)
+			continue;
+
+		ret = q6dsp_clk_request(cc, clk);
+		if (ret) {
+			dev_err(dev, "Failed to restore %s: %d\n",
+				clk_hw_get_name(&clk->hw), ret);
+			continue;
+		}
+
+		clk->lost = false;
+	}
+}
+EXPORT_SYMBOL_GPL(q6dsp_clock_dsp_up);
diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
index 3770d81f2bd6..e4655a0b77c6 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
@@ -26,5 +26,7 @@ struct q6dsp_clk_desc {
 };
 
 int q6dsp_clock_dev_probe(struct platform_device *pdev);
+void q6dsp_clock_dsp_down(struct device *dev);
+void q6dsp_clock_dsp_up(struct device *dev);
 
 #endif  /* __Q6DSP_AUDIO_CLOCKS_H__ */
-- 
2.43.0

