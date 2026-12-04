Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383905;
	b=alvl60pTWyEmnMfDabMjRzDjWEG4yn8Rj0iaMMLd3kHHtcyNpoxQlWSdR99mwecestW7
	 4rjbmPSEyCq8WC6D68EUWVTfNLROGTs4M3pD2gwcxZGjHR5htmxRyvSPuqiYQi/r6CuOS
	 lP1hBpoa1EFAudEnSygsqUIKfCXEApJnTG3RQV49P0K2ppIo1eSU2ucsSBctetg8sSrdp
	 zCQYVbnrFONIT2j3vYeJWrBZ8xX4mfqY+mCOHonN+8x7L+WK73RuSsGljkVdRouaD3vKF
	 KFW3BvQwQFR5n7Y9Xnzpb4FrKuDhwmaeBq9giHeiX2F9ytaYdDjD2OwqekBE+GD03tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
	b=U2e5YRxGV3Ezby7nSLijH504el96xxiE56qUydicUSHS/NIIlyX1mwyOPM1yFjllhwaz
	 VFB3P66UlU6Ns0EfxWe4QbuN3O+K4DBNzgcRIX7hBMb1oCmlY3zpmfukPwUQ1t0EQp8Cw
	 hXOEezO2pOPl2X4mycGwbxxNu3md11yP082NAbE9JHEmxcaUjRszgzTwfz78axsU57bJ0
	 hIsEKRaXVJnd3ulsL2b5eMT0TN58ExOrG0jaud/PICXU2Gp41X62OftXyPlhL0KC3sZSs
	 VKMHGNAi7DYl4gVVgclLVM+aFbFhzPDJJz5zBrvmNmD6jsPiwIIhzy0b/EQ1PNRtWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNkWPiBT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJuWUa+4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6DF60A5BE2
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6DF60A5BE2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNkWPiBT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJuWUa+4
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIrxu2325428
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Fd7VeBZCLob
	3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=; b=mNkWPiBTPrb3RNYrL1aKKYwryqS
	JiT1TmEDRMC4L3QE2537gcCTQnWRIEy2hhTA21QvDS73RtsnV7jEYoJyo7DGh5Fi
	NnYkAiEHy0JaVAaftWvY2TQw5n4IAYcYriNg4Y5jgQaWit0UefD751YFvngETJTW
	rv+pOEOYAgyH81NU7ho+pKUquQt9CH4rBYCgqH8HE8fBFqMIHkr1BI2Pgv0lIcIn
	9o7CMhWQexstvILPHQFRo+jOpmRbctrzAGXhcKoBJkzjqnNyyO+nDuldEir4gvbn
	9UvpL6yx6Ihhad6Krru/acqueok71u3j3CMe43foa+vpaC9pvt8trJbpgUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh44r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639e1so92472185a.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383903; x=1796988703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
        b=TJuWUa+4/zVbtCM+RWtD4I5RRogG8Nnf+gXXTX3T8I5WshFCX/myTidr+V+dwLsbW4
         X4XsLH20u6xe8jGxeVoj/SLSFw2d7IMOrTRKny/vJC7nylcyM7yEqqcMkjLFoLQKplv7
         V2lyXMwm8B5AAQdlunRsYfT0WfFGDL2zxXYMIaMEozahBfdbD2GurWac//xfB45B8jQL
         bNz8HnD9T23q4ztFnlH11ddjls4GU+nsLMfxUtEXhqDoGjw5byzvuMh1U6He+pv4fPDC
         KT84d9R/VANcBGKM2eU90bAvP5UkTrSskq7Zk0NvYnpniTqVPMUx6BbHnPlSd/dqQVvy
         MT9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383903; x=1796988703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fd7VeBZCLob3XHMFvUE5N1R1JWA5gAQrQh36FYYTaBU=;
        b=JRhHtsBOhNTTrWjlD+swpRhHygnFUHVcrnU/Zq0+DUtn5GbvKihk1San3x73OmM8Or
         ZE3m1sJNZXZ91MzxDIJCQsQOc/HnNkxEbgA5A0EpJHxPjVbdx58YWjpG3esMiGRcPdwp
         vwNRgIs9MqJPmU2HUbXqqGwJC02Sgw1PGvYrOeRlIE/f5NOZH8FGs4iCcriCDYG00X88
         b+0K2Kk6RPpyMejoCjutqU6NDuTmiNTzNpn0zp8g1cH2z2RzRWmLLtecME7lehKFwAPb
         N2/YiYxb2UVDp7u5XVEvVbbxI2bAVcG7jksMt1PixhBu1YN8gj4DZLpH2adX4cS5HYJN
         ponw==
X-Forwarded-Encrypted: i=1; AL+hErHLCUwGasE6zoL4Z5ONBxbL1/JCRaiDRA4pfme9lPyKNJSC9NBSgpGpFwS9mXnsFx4nQQNibJmBu/pK6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/17AWtc9rIcObz26KSNO1fNm1Nn91C/Xzo7NOAUmY/Ea/U8qTW
	NAfhGnj55A76oTgCZ7pT9g1Lpii7zQGjipPd+gjto27TumKmYP/xmFgk87xTUcCArXDgnZLP9Qw
	NwEJwjaAHxWA084KDWrwmuxlcCYW1cRIQfp3KbYG7YqOjrZYr5esRZ+tduk8QgJooBQ==
X-Gm-Gg: AZFdTZdM03mBztQbFYmNZBk59tWkJf9RAbksFEqnEPiMRYRRaGZZSzOB3Q+8KPz8pyI
	CBXtnAvN3B5eJdIjSmVSFroufPCuo9RDkuE+VxxIMVTeSFX3OD1sXwx8W10k+II8basRjBR2hfR
	tmvfkS6Sn/VPBn6wDs6NQmonDnPc+Tkl9MbEdD4KadhwwM0YvIjbJOD5O+IEVht64GPXtzKH1Bm
	9cZlchha0GY0cLR5X0zH8mupopBDgsKBRTN1/j6nJYsIBfCidM4h23SybyaxdtnfRgxhjU0eFEX
	4701+jCORW0CM6rm93/MWUuoPCjHRPvclFOhRfIQGoIN2sTcqN6sg9MADa3H17Nei3yE7wyO8vs
	06adpUTNy5F+klMDVrns1jLIrnVHTcwDHJhaVG5w1aVlxWaE5ov2xXyZ1pH9v+JAw
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id af79cd13be357-94a82dfd355mr215851685a.56.1796383902645;
        Fri, 04 Dec 2026 03:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id af79cd13be357-94a82dfd355mr215845385a.56.1796383901925;
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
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
Subject: [PATCH v5 13/24] ASoC: qcom: audioreach: add speaker protection calibration trigger infrastructure
Date: Fri,  4 Dec 2026 11:30:49 +0000
Message-ID: <20261204113101.1141644-14-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ntsra5BFsuseNhJi8QGxRPqv924qtyHR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXy0L/05Chfprw
 0yV1+XyEgGfGPxE58v3Kyulpunpf0Dr44iBwZlxs2sS0X/nKOJQOyX3Mz+9lLAfSRA6gyg9vXg3
 6QayGuEHdMlTbzD3ynQGf+qaxSRsYGg=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a49f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=oKUF8eVsNXJyzI7buDYA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+v2DMl49Qvh2
 S25RqMxXLkhRkm6I5OYUQAUKUyhUQ79pP5Ljyrh0WgErhB5PkBTDTnLY9qxeqsNJ9hS3pIWXFPM
 1urtCLuLyBP8EAQ5xz5cRyE9IsMhiuPJf3vp3i7U0z5qBHGt6q+KQ9UqBK0qE4iJu5ixzCQG+vf
 S96idDZRhhAKL/2cJBjAFXhtxY8PVlzXBbocbzBzVYzmq5PWYBhljF6Z8pz25weSQitnjhUPhYM
 RzJAtIuvTLQ2W1275VRP6NS8MxUhkJixEEZHOEhGY4WDUVkvW9yDv3Ym9rPDDpfS9GktTMvK7SX
 bU8Y/BaHp/FWUQgv6fPyjyWsbDhckFw9ayBOwtdPAHc1zoVCRnurF34AjbKUPCFSpuP5WRhrLfr
 pi+PwWl0bMTp5Srr9a/N4AsjOWvea3FrnD7H0ZwCay7vJ9hSzUCIT+bTXqCFtYMbL7mhLonYtwZ
 zAZxhUHhqAwwneiCB9Q==
X-Proofpoint-GUID: ntsra5BFsuseNhJi8QGxRPqv924qtyHR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Introduce the speaker protection operation mode as an internal state
(default Normal) and a write-only edge trigger to start a calibration
run:

 - sp_operation_mode holds the current mode;
   audioreach_get_sp_operation_mode() exposes it as read-only status
   for userspace kcontrols.
 - audioreach_trigger_sp_calibration() flips Normal -> Calibration via
   cmpxchg, returning -EBUSY if a run is already in flight, and arms a
   60 s watchdog to bound the armed state.
 - On the DSP reporting terminal state for every speaker, the mode
   auto-returns to Normal and the watchdog is cancelled. The VI module
   path uses the current mode on the next configure.

The calibration run is edge-triggered rather than a user-visible mode
so a stale alsactl state file cannot flip the DSP into Calibration and
nothing can leave the system stuck there.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 91 ++++++++++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  3 +
 sound/soc/qcom/qdsp6/q6apm.c      |  2 +
 3 files changed, 82 insertions(+), 14 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index a187e0b13633..be37681f467f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -5,6 +5,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/pcm.h>
@@ -13,6 +14,8 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+static u32 sp_operation_mode;
+
 enum sp_vi_cali_state {
 	SP_VI_CALI_IDLE,	/* Not calibrating */
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
@@ -1456,6 +1459,65 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+u32 audioreach_get_sp_operation_mode(void)
+{
+	return READ_ONCE(sp_operation_mode);
+}
+
+/*
+ * Calibration is edge-triggered rather than a user-visible mode. Guard
+ * against a trigger write while a run is still in flight, and bound the
+ * armed state with a watchdog so a trigger without a matching playback
+ * does not leave the system in Calibration forever.
+ */
+#define SP_CAL_WATCHDOG_SECS	60
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
+
+static void audioreach_sp_disarm_vi(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+	sp_vi_r0.armed = false;
+}
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
+		return;
+
+	audioreach_sp_disarm_vi();
+	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+}
+
+/* Finish before writing the mode so a trigger racing in cannot be clobbered */
+static void audioreach_sp_finish_calibration(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+}
+
+/* Release the delayed work from the module on unload so the timer cannot fire */
+void audioreach_sp_shutdown(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
+
+int audioreach_trigger_sp_calibration(void)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
+		    PARAM_ID_SP_VI_OP_MODE_CALIBRATION) !=
+	    PARAM_ID_SP_VI_OP_MODE_NORMAL)
+		return -EBUSY;
+
+	schedule_delayed_work(&sp_cal_watchdog,
+			      SP_CAL_WATCHDOG_SECS * HZ);
+	return 0;
+}
+
 static bool sp_vi_cali_state_is_failure(u32 state)
 {
 	return state == VI_CALIBRATION_STATE_FAILED ||
@@ -1506,10 +1568,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 	unsigned int i;
 	u32 bit;
 
-	/* A payload with no entries gives no new information */
-	if (!num_ch)
-		return;
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1566,14 +1624,16 @@ void audioreach_vi_calibration_event(struct device *dev,
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+
+	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
+	audioreach_sp_finish_calibration();
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 uint32_t operation_mode)
+					 const struct audioreach_module *module)
 {
 	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 operation_mode);
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
@@ -1615,7 +1675,8 @@ static void audioreach_arm_vi_calibration(void)
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
-					    const struct audioreach_module_config *mcfg)
+					    const struct audioreach_module_config *mcfg,
+					    u32 mode)
 {
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
@@ -1640,11 +1701,13 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
-	audioreach_arm_vi_calibration();
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_arm_vi_calibration();
 
-	rc = audioreach_register_events(graph, module);
-	if (rc)
-		return rc;
+		rc = audioreach_register_events(graph, module);
+		if (rc)
+			return rc;
+	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
@@ -1668,7 +1731,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	/* The DSP calls this field num_speakers for the VI module */
 	op_cfg->cfg.num_channels = num_speakers;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+	op_cfg->cfg.operation_mode = mode;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1760,7 +1823,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_CALIBRATION);
+						   READ_ONCE(sp_operation_mode));
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 062727d09612..9f1ef0a3e510 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1113,9 +1113,12 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+u32 audioreach_get_sp_operation_mode(void);
+int audioreach_trigger_sp_calibration(void);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_sp_shutdown(void);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..6494eb80f089 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -950,6 +950,8 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
+	/* Release the SP calibration watchdog before the module goes away */
+	audioreach_sp_shutdown();
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
-- 
2.53.0

