Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422217;
	b=kFrPXKrGgIV0IPNeGARYlHin5qnrAmVIymzirDo79/Gvv/APLGx4dtOTYdP0EeOX/abj
	 hWhAf0V9M6f/CgOM7OizUc+q6FX/f4sGQAKmSTNVlDKaarGmBgnM3Qdl6UmdAK/WoaqSA
	 JUbyC1QQPkdg/ECzKWJ/ScgogP5tMOyeKaT/enwbAgm7X/cyGwQg6dGNQKHAcAWP61l2e
	 +3yy75jQrahXJ6idBoIAZCp+dfCOyy2uUXOwffynyo2B3YacSUjkZZZb4O5pw+cOUt1jc
	 Jl1AfV/FlMy3gPl3JccMipPVEjn8hNfwf8xmBNtCc+26JSv8VIIzq87MwGyoetUzuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GEoJz916pyIIuihBmE93OCSXg6UIHHg0gjO07N9/SkE=;
	b=LwEVn4Rxsdzvf+kVGavIYyCJpIjBhBA82UptO+p8G4hET8jnWvaofRGE59nKGUWwjuss
	 pn2VmpxCoQMT8Hq5OcNwCVVQ576eyuwoPX/iSVRY1OuLEPE+qh0G+68lj9Or4Dc1weXl6
	 6HXzVio/MA74P4fFkVzdDBARrcnOyPVQX8oGL0QjJLQq+hyelPxi2OYQXt1AaI4oMbb3n
	 eJQnkP+Qxw93YyDzV2W5FKi0u6CyNDd/fyVGqvnc3gEoyt8se9PO3keTABy52j43bx2aC
	 4rf+67jvfcMXp2c7MgD+h8+cY+gbeeShfIQfmrJoGt13qurcOm84jwXqd+QJtZb7QZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lOY1g/wq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLCC28Im;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF51606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF51606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOY1g/wq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLCC28Im
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbN142030879
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEoJz916pyIIuihBmE93OCSXg6UIHHg0gjO07N9/SkE=; b=lOY1g/wqxL0hmOwq
	OER0AbX1IJ/3wL0VJto/a+7g503+Y92Wqw5PFx8iHA6f8oSVMTkNofaGVLwuTkTb
	l0S9hEgpnYAQN1y+HU5cDL7bvmsaZhe4D997jLrDPEUZHr5OvwLuOSpb+ERdwhxL
	/3RJvIRkBZCVC8YL0YtD9qiliAGp8NGrUDVr9RnIVYGavoFz58G/D22kXglVX14O
	iDuei5v5bxMwo4UOHf7vmseW+tMzaorBj0uysu4xmlPsvCUa41/cUyTK76IZUzDu
	K9jk83jPIZvjNou/TCAiExpnMqJNkO6yBHcK3UfGB2rUUnb+iG3uZGKVAeQSxlj0
	VkIcEA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjbbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:56 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so31527121cf.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422215; x=1798027015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEoJz916pyIIuihBmE93OCSXg6UIHHg0gjO07N9/SkE=;
        b=BLCC28Im9EYCKwGmBe5GIrtKzfiuFahz6BcJvU8Ae5Qjid+bVjmqzAWQQkiQZWEABY
         zYstqwLDs9BaRrVEExLP97EnvhusOdXIPpE9a7SrkeO4htV9arLJAik4mW/xV558a2nF
         BgU/bb4rgh9eV/T95IhMLebqKRf5RvNi8oHCD1S8NFjMbB1uoKQMA4tCCEyyOnDJahib
         jATGv4iPFF6yFCg/lYeSxPQMH7PQyCRklZMnYrvujgLn1YwFnq4uBszSBW0FUsk4z79b
         TpIaNRWPftTDL06mF9eGu4tV6UOYKRqL2cbglirCqsgyw4S9YrTJoY1s1FkYx4QcJ+aD
         XoQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422215; x=1798027015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEoJz916pyIIuihBmE93OCSXg6UIHHg0gjO07N9/SkE=;
        b=mv45e54v6EV1vBGFVPdAvX+1bTysJyeeQbTX8eg/zx/jPBK+ssnm7i2PceakvEXuta
         53cuK+plw97vLYMEBkztxd0CK5EYErJqTvViAUqDPbRf9gbP8qlqfbBFA9KzdBiaCiYn
         MC9ljcTfwLn7f/NklI2naqN66EUrCP9nIXxcJKvYnHnm/ylbQgfLfUuMd9r0tLfVpaD4
         u55MUGo6mrL/y/Jvv6R7WlqEaz3YyMuCYk1xttJAz/Qot/shO1k+Di6y6FJ1caG7YUYC
         ZGjUcN8cuH/K11hFX5C/6PKOKAMq5s52Q+x0/jEgWZvcWNDpfe3krfiAzJu+Hzz5sYrf
         Pj0g==
X-Gm-Message-State: AB4q+uGKk2wCdUsRutxSY1bVs/cK7uMKKCxcH0y4G0xJfbZZXPXaWOAa
	GMN/kI4iNw4yV4l9hhF3MDRbaQmcEbnEDW2pmyj39F3+/BNne4/NqVjxswOZrz5YetptWhwVJQx
	5LCTcC00IDaYz4k+cygKt6JCQ4tL8PZhou8sVbmrFLnV+eMX45zpy6FYeQLUgyRh5lA==
X-Gm-Gg: AZFdTZeKtzpnHZnQdHGtcnRsV6Jhe4EUvsIUSA8PQQE867ErXGajTOrfMSLqZ6KZ18G
	hJtUQ3ezCQPxyVL13oXxKQx3c70/2NOn+3e3C3Qbyzg9xn8bcDGaVawXqlwKCEjAwUONRkIuJzZ
	VqftybBBQcyBhne4Zu6QKOrSkgHEuqEx9xuNt6acwt0evS9uCzgky7aul+oDXUrILKrLDvcSfWt
	nuySga0j5Cn6UczPyK4aLZllZvRfLauRZdGD5bv3Bn0KiV/8rE5kMuiOm9M9Xk+rhmmtHit/kwx
	bgbWNuTjQxWL50qDdQmwx9M+MibYUTTgl0qmZnjqyRbP9kqpJUTAny3KN/dlkDZLfHfBziBklYo
	BFAxaq/DSqdIEdyLYg78nUXUIH2iD97Y5fEqaUeiLksxJ74rHX/jGGDTPsFDzkFuVR8oNhJnV4k
	4mF1zITd87Mlsf72ZnjlnCdSSTfL2bMc42/dMNHyU+ZkbBRSfGfnLSqBv5TJaFdBEY76WwMqmO
X-Received: by 2002:a05:622a:14cf:b0:55f:77ec:d8e0 with SMTP id d75a77b69052e-5603de49b4dmr44591861cf.76.1797422214916;
        Wed, 16 Dec 2026 03:56:54 -0800 (PST)
X-Received: by 2002:a05:622a:14cf:b0:55f:77ec:d8e0 with SMTP id d75a77b69052e-5603de49b4dmr44591601cf.76.1797422214375;
        Wed, 16 Dec 2026 03:56:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c5c9sm1167706e87.51.2026.12.16.03.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:56:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:56:46 +0200
Subject: [PATCH 1/2] soundwire: qcom: serialize the accesses to the WCD AHB
 bridge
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
Message-Id: <20261216-swr-qcom-clock-stop-v1-1-7ce09519540e@oss.qualcomm.com>
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2237;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XQrgYxbMqw7XVphohBi+tbDlfliV7iwPwHUiLTGS8gM=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZSTZPLXa6d/z8a3szedsHX4POjFbbxLg52IT66c6TEN
 YW+XE7rZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEbvpwMCwLnRLZsd6Mex/f
 q2CeJoeNLAX++uzHWbxWVU036xG1FEoN4Y14de7HCjbV1ZGRbBv5Pzxd3HmY6cPrP72uYg0cTfl
 5NTNDMnLKNut/+O7S51v258jEnTuM9385Vzatyn/Lml4735MdOke8OHhOLL2wNY9/wsvX3U3Wrj
 Kv3R+a5Fz8tSl9YzqHRuDUSbXHFE/t/SS6paty68FIixoda4Y3K/+xZu25dZDJ7WGMz/S3f9I+N
 DJa1InrGuxrqHT5nD6ZTbLwkMDpBdoarT/lVkn35PyvEjrFLhl90kUyhvH6Ub+oXM/Az8VJ4RyP
 /rm3Pr0Rc3hivsvqiA/Zuf+k7A4nRDb5fq0Mr9VU/j8VAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: lGL9hhyTQ5LA-SmuyA-lcAQZHU26NG_P
X-Proofpoint-ORIG-GUID: lGL9hhyTQ5LA-SmuyA-lcAQZHU26NG_P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXzcfb6dIemuSZ
 YX0W9FM9Vy11RZPMWoa45rm6EZAU5fSd43b3s+DGTnwIGMVlrCUjeIKO2fQgMGSl9evI9O9w2ul
 wgCvJHHe09ErdJpqnx/ph3icvd9bqGo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXyTIre90aIznB
 Bf/kuN7pzIV7NDonoJbwE2flzhRLumGj6f1KDNRHz6Vvw1r3k/tOweMcUYkUDd/CNpmgrmsqVWQ
 jsD3D9PfjBCh+3bSB4grmag65xVzQkcQ6Z+3Bic7xGvnJEm2PDZ4WkYU3qW6cI4oG030otOOlJ0
 3xSeSDvFy6oZ/H0Bf6cqQ3MxExgz5GKbstoWPmugokbYwAanNiNzjZeCMVyH9l7pu6KbCe1Nz/N
 c5Z7GGTdIRyZkX3+k8WOYEyRl5mG0cKjjsLEf+WhBneNzyz2Qfr/bgkNhib9qOF+MXWmJqgO+mb
 6K5aHMC83JPhQ2OyJ81AuCkrlHDWyKVp3YUZSYpD/ziH2Fh5dmaLYLA0svLkrBeR6BDZPzY1hxr
 tsmA8/e2W3MwIGIgHm7dPeSn5M5YFcts1AVnvdRYVZRXd5XHHi01l5HLcPdZOASCy983AiCzNJP
 tSxRSL96JndD+Zi22Ng==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b227c88 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=eC3BXiMi2oL_wYbV77MA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On RB3 the enumeration of the WCD934x SoundWire bus at times reads a
device ID with half of it zeroed, such as 0x120217200000 instead of
0x120217201000, and adds a device that doesn't exist.

The registers of a controller in a WCD codec are reached through the
codec's AHB bridge: a read writes the address of the register and then
reads the data, and a write sets the data and then the address. The
interrupt thread and SoundWire transfers from other threads use the
bridge at the same time, so another access can come between the two
steps, and the read returns the data of another register or the write
goes to the wrong one.

Hold a lock over each access to the bridge.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index e48baf0883f1..a7457cbe961d 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -236,6 +236,7 @@ struct qcom_swrm_ctrl {
 	struct mutex port_lock;
 	/* Interrupt mask and broadcast completion lock */
 	struct mutex intr_lock;
+	struct mutex ahb_lock;
 	struct clk *hclk;
 	int irq;
 	u32 ee;
@@ -422,6 +423,8 @@ static int qcom_swrm_ahb_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
 	struct regmap *wcd_regmap = ctrl->regmap;
 	int ret;
 
+	guard(mutex)(&ctrl->ahb_lock);
+
 	/* pg register + offset */
 	ret = regmap_bulk_write(wcd_regmap, SWRM_AHB_BRIDGE_RD_ADDR_0,
 			  (u8 *)&reg, 4);
@@ -441,6 +444,9 @@ static int qcom_swrm_ahb_reg_write(struct qcom_swrm_ctrl *ctrl,
 {
 	struct regmap *wcd_regmap = ctrl->regmap;
 	int ret;
+
+	guard(mutex)(&ctrl->ahb_lock);
+
 	/* pg register + offset */
 	ret = regmap_bulk_write(wcd_regmap, SWRM_AHB_BRIDGE_WR_DATA_0,
 			  (u8 *)&val, 4);
@@ -2003,6 +2009,7 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	dev_set_drvdata(&pdev->dev, ctrl);
 	mutex_init(&ctrl->port_lock);
 	mutex_init(&ctrl->intr_lock);
+	mutex_init(&ctrl->ahb_lock);
 	init_completion(&ctrl->broadcast);
 	init_completion(&ctrl->enumeration);
 

-- 
2.47.3

