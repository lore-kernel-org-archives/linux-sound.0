Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422219;
	b=h8FVe8AgW31pYMI4US2BSIxzV/l5b7OsjL8ihAQL2aW6b3DnxZvKCedRpKe8G5o62KFV
	 ig5Ece9cTX+DKyl+KQpa98s72VV38kEObNCHdSY7X0h0Gq7/WKO+cCkdTRMcV9ZR6b334
	 SmOAxPh07EwNMr2k+BeJEA3asFlS7ixldJwEs5SYZEktkRrq1XlGYBDam6wVsXYsb1TIp
	 iC3q1jw2aO+66z8KeJhPHleU8JtVmpFow1kGpM3b1DMPmMWYSLLjCiuMn2mlxLiawARhI
	 6VZ6Nj6XPdWtPkgyONEFj88bMyofcsQFHiqQ6Zb43xwkZsO8nkEzSW6P0lwshwQCUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=;
	b=qfTSYfm6f5yb5p7FtyFBi3ScoL4Cw26esnX+y9rJ+Gy8aan5cLpuyF99ADtPaA1hjOoh
	 QJrfKP0Ockf1i8ZhpME6ffZfa5/gAC/1n7MVcx31jWAE7lVEJI6BsHTwNvFmtqn9gvu/S
	 q8PmbLon4Kngwhm74M+fFki7NU8HRvzSR/IXNayc3DEZU1qEvGnTTbQD5X0WGSeVd56km
	 qzJWqn184pVd7d9xx49Oicn6FJ9LeyuJ9g3GUDJMRvFIEnRTk+wVfgW/K6LOG0UlyN6nV
	 FG59KgmWGLEW1OfElYaxCfxrB69o6xk5PGVjdeh7H7z3yJ8Up9WUt7Mw6lULeMZPlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SLP3tcq+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fj09jWM4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48066606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48066606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SLP3tcq+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fj09jWM4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKK61405478
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=; b=SLP3tcq+UXN648ou
	W1e9K+Wg2jwSRcHYJOmlZRQRHabJh6OU+5ZnypM6Gb1wS0GXc4X7JcTwEOiO+NZl
	6LVaPZrxcKvS7j/LHwdRH7uQN2iGWRtmf1zhRQRO9hCrVXSjqzifWasct5p4vuZN
	CcNHeLYlBXTnQ48+wHKO02vmwmO4lzPgtaGw+B6pZM8qZgdOoo/ldfaXpZkRDmh4
	f+YGYqtL2yoh284uOyqeqDt7C5C6UcpRGUplZ8OWALgqNvrHu0Swmg4P8fIpbyYS
	pe8iKEO+UM0JlihfrwHMi9LmPxfiWrOfxtWJjNfp2LjbbLbUDK37kk4d2BtTwWrI
	+FeqXg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bjwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55bb7f70b06so33564411cf.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422216; x=1798027016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=;
        b=Fj09jWM4iAgT6CCBRvDQ+oPratlF2BY/UEgfVvSrygbpcw6+HsrH6QcsAFcUcFXoZz
         O/V/pgilce9bC9o7499e8TMdeln3BFxgxgtbvpfQzpZsdw9WY1u3hwwBvjYLZsI8syvO
         b9oVDbeF1RUVyz+3HwyDnhZ1BHdojERi9bOYZjrfdfZUWs5nbB1io0e9jyXRF4r9SUpH
         pOJ8zGJRrB3oyVdjzrgXHPym00ny9jMYVp7iHltpbg+/icbeAea7VKT9GEQFkKjOE3c6
         SOVq1TnXfk9z/BEexYzDJxAmXsHPXNl7ry9Q6F9X0Oz69sL1AVanhEvHW/xoHM9Hwpl2
         rpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422216; x=1798027016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=;
        b=tsnl+hdfeUuWTXcSC5Z0Pc17Kd/3BsyDBoJfIUMonj70gB6nq6uHqtksunidvy3gEv
         F9pcaW8dBUokBaSP6ZPR5afOg4vHaLypxQvVzR1Ma/oNTGuUACgVP6Hh66y4w5SDj2YA
         Evy2rFON8Svj8QV8kKNRPFifabFT0MapPOwKduGPS6Fa8ZNNsz7UDPGKjSh/uRohOzBX
         arIen0r9cmcVMMjLzIhARnosalVIBxpeUNXKsdpEM9dG7Ul49geZcuf8g/xOTX6DIQMv
         y1uk1WL96PuWjRcEqlZZvIBdxUbV+Mc/bxvBajCAswfdLWmIT36ewS6uGeNFfHfug/+u
         gUCA==
X-Gm-Message-State: AB4q+uGAGker7x62vvlgUwpwPAnYpfzGKn8iHlRW1eiJDLVnkbGUamvj
	AuN20hFjvjcY3KIxkvJt+PSDz9CGp99TBnh7nF/SNauvFWRd0Swy8wTgs4LqhSFr378LFokwN9W
	KCPoILVqe/o7lLIQcuorJ6I7Ed+0p10ECBEev+oVYimZ7Mv0TUqEJm6GdiEuRGS93Iw==
X-Gm-Gg: AZFdTZdUGgGIphAeH7sDA+UOrb5g/sQ4GTn/qzljmY3xDK9PhEJkXxkGO0uRPGESatL
	VjZd+ZJ5iBk/GLknnNJbmLdLxozqatOfnkiSDqkt7m3xXJgtKKM2rr/5D8sRRvOFq02lmZjcNhp
	c0arQtGMGZedc0mUxQmy0QW23k8f/z2kXQY47izF5Q2XY5rtCYYNX5NsiugjxIkGk1Lu1qN83pJ
	52633nkHHURkimRs4tC/iHtyjFgYcwAMtrPzwGaB9ZX02kbDjIA37d+81VoxqB7N3LcSVqXFm0d
	5VB34LF25Blz45JXtXX+n7KElY4UUUxnJikYHys+3F75YkUTaJGwWMTKPl187SyDdZwVgYnQ/US
	bM09tRQzYqzIJFlGC5m8ktvFiS8WXQuFaxePHb48F9iAS1hBDaiMkzbfXCU6LJTC/m+1Nzu4qxb
	Yu2MLN02LdmjnzsNy/u39/G8YrNlwIMDIhTCBTpi+gSdhZQcVEoo+UvPJazNumyfC/WL18eGgE
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26528151cf.21.1797422216342;
        Wed, 16 Dec 2026 03:56:56 -0800 (PST)
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26527961cf.21.1797422215880;
        Wed, 16 Dec 2026 03:56:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c5c9sm1167706e87.51.2026.12.16.03.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:56:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:56:47 +0200
Subject: [PATCH 2/2] soundwire: qcom: decide on clock stop when suspending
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
Message-Id: <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2701;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IigHFnGhQf+44oaJdWnByiUijwXx769VnAjXR3naVR8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInyDeGY8ze/pUMp7qw81xsFOR6GrYD0kGA12C
 DKPGx5EsS2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8gwAKCRCLPIo+Aiko
 1Ze6B/43O6fPhJxNPu5pSDz4U9fo55tSD1lHe+Hd1tY2FSHnGzkh0LzvHIkdqsd2IenNm5jLz0Q
 aGMSywX5eNoMZKO0hRHx0U8UeD3OXH4+UzkAMYGz3apHoXAIwpFloxJZIC74jfZZVGuFfRmUpVi
 hinaae8EYS+jcx5MqcjBrw0cx0SqIosMQoO0kJKhgIMIMc0Lk+L5DWBhSLHpsXIGe1ygCzE1qDp
 Rzon9HrSHfyyhh1i4pTWJWMplWc8QQ4/fAs8ZiFoCy2O72wUYbhnbxLGTftg+tXSUWgFKcC8c9T
 HrXYp22J9Sci/j4IE0XgO6fXNqmWKfph3Lk8/q9JBrH725wj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXydVtsrTPP4pe
 LaIlCi2SND9WVRCwU2eNafAC3s+XVSmQflVY9h1bFQOFsvMa5pLsUmOgERHUwOnuCgAjPIBx5nq
 0UJv9biYgb5vXMpIDh8ZlY+rgZE//+g=
X-Proofpoint-GUID: 99R6VO9A-ntw1gQmfVYL8ph6xgMpHle0
X-Proofpoint-ORIG-GUID: 99R6VO9A-ntw1gQmfVYL8ph6xgMpHle0
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b227c8a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=MvG5ibF6UzVDhN5Ox40A:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX5gMkIIJ9d3gh
 KnnjsPjtt9Fty7F0NAdUj2xtslx38vM6Qgyvf+pDNczK0v7UpOUzAa9xyosaHeC86R3ZW+CjDa2
 3t+LPSLqRg/7miHPOZJVcSg/uL3CpB6hpoVtkLIaI0cclyWHo+minUPUBCoh9EBtx0N+GpZgE1S
 GPzitCjlXb9+YpZ+KNbUdfGwpTZho50u/EqMbIb9EVUMp5oE+SmRmnHLRFeuTrO+qx5PSBANl9E
 3S1TBw7fgL06mp9Db1F0n/qU1KnQgo5qeT2ZzXf8Oim+e5+r0F9ic+LP1rTa9eV1Vept12WH3AJ
 JlVUtcnPAtNtvOdPrYI+sSKBZXUPU6DDymQ5EkzgjwD6rua5ckUDS5uFOpNPWmQLeuFmJJadEbx
 bYOIpAWYlO8FJ7i0p7ShdeFNb+4xz+GHNKMBSavD9T+OGJq5yQCN+UTVw78qz2H3YrwbOzmi46O
 wONJxS+DsYSMLkVGKhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On RB3 the WCD934x SoundWire link at times stays down after a runtime
resume, and the WSA881x amplifiers on it never attach again:

  qcom-soundwire wcd934x-soundwire.4.auto: swrm_wait_for_frame_gen_enabled: link status not disconnected
  qcom-soundwire wcd934x-soundwire.4.auto: link failed to connect

The WSA881x doesn't support clock stop, so the controller has to be reset
and initialised again on resume. qcom_swrm_enumerate() works this out
from the last device it enumerates: it clears clock_stop_not_supported
and sets it again only if that device declares clk_stop_mode1. A device
whose driver hasn't set its properties yet, or one that isn't on the bus
at all, leaves it cleared, and the controller then stops the clock on
suspend and resumes without the reset.

Decide on suspend instead, from all the devices of the bus, so that one
that doesn't support clock stop always gets the reset.

Fixes: 4830bfa2c812 ("soundwire: qcom: set clk stop need reset flag at runtime")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a7457cbe961d..c695393fc204 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -776,14 +776,10 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 
 		sdw_extract_slave_id(bus, addr, &id);
 		found = false;
-		ctrl->clock_stop_not_supported = false;
 		/* Now compare with entries */
 		list_for_each_entry_safe(slave, _s, &bus->slaves, node) {
 			if (sdw_compare_devid(slave, id) == 0) {
 				qcom_swrm_set_slave_dev_num(bus, slave, i);
-				if (slave->prop.clk_stop_mode1)
-					ctrl->clock_stop_not_supported = true;
-
 				found = true;
 				break;
 			}
@@ -2279,6 +2275,19 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static bool qcom_swrm_clock_stop_supported(struct qcom_swrm_ctrl *ctrl)
+{
+	struct sdw_slave *slave;
+
+	guard(mutex)(&ctrl->bus.bus_lock);
+	list_for_each_entry(slave, &ctrl->bus.slaves, node) {
+		if (slave->prop.clk_stop_mode1)
+			return false;
+	}
+
+	return true;
+}
+
 static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
@@ -2290,6 +2299,8 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 		return 0;
 	}
 
+	ctrl->clock_stop_not_supported = !qcom_swrm_clock_stop_supported(ctrl);
+
 	swrm_wait_for_wr_fifo_done(ctrl);
 	if (!ctrl->clock_stop_not_supported) {
 		/* Mask bus clash interrupt */

-- 
2.47.3

