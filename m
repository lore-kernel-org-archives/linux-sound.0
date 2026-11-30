Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025227;
	b=e+vLAZKO7mUAjKV5oPEcBomJFsXRy2lgdctyqLXy5AYJHNhXVILI5SB7F2GRoBlj3CoG
	 UWlk+e7c/azjBCOeiE7c9lPfwSBoYuhWzg2VyETEaqamiDrwDAN36gVQuVR2K+SP7C5tc
	 gGXbqMNUZpwKONYD29ptsf/6zin3z6x6w+0UqzKqLyD3HAC6TuLDKk8f6bFYkwGQbgnuj
	 BGC/OXPS2ATrhkd6G6yDVXGH5JX5l+Pdit//nqbn1f+7c+ZGDCa/8Zc40WM7xkgZVUIQd
	 cre+fuH3kimxxQoGtRKcUkJdkM26p+/ctZOn8aJFUtjGCZk/dmcdGlRK+rd3DT37HlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEwK/gKWChM=;
	b=2nOlPao41/W/1j2NQ40eBFbITDLIRG2G8/0BSkYOQKp87xPjPCD6e3sRXc+b7kgKv/aB
	 1BWcUhNkCiITmezE+QJAbEe8sUX/zol2aoncwknI08dLbSevnHTjXIK221NOe1/xYCFx6
	 DrB69PbnnLzEghzwE5GtUKHwR7or6HANiSnuMTEmOir2LP/LcASrgml4flEwl029ZkQ/2
	 4NCw8Rp2qvdEfHx0v2O9xqnA7O5Ts/YgU4EDec3jC0fq08XH6cGNjswaM4g8yhvqXZHBc
	 8z55SOWj46Ne1h2LsBktefEp0QyU/a6Nw/tyT14gZrfJ9K9aw9B4SxsqMbQjyNPpycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLBGqnQW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLtV6sUf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CD2606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CD2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLBGqnQW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLtV6sUf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GGAo1713669
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEw
	K/gKWChM=; b=oLBGqnQWydVMYkSZJPYIOUTkxAThwKQnlQdXa39HeV5JvgQdHk6
	If2QAU+P1W1PLeqY+DtEA7cYYRFtkZBUhBilzLPDKVIP4OjdI/nF9OtCwOzE6qWu
	vht3MYLBsgnhi40+FujJJPJ1i3/K3o9uNSnXKKiMZKAhAdEhuHgDb6vpI9mJmXIi
	b7JEeIpkXzsxTmyJqx/04/P4mzqc/5SMWIX0Ba/pN8uS3YLAwRMouOUzv7pKcYk3
	WM++V6Bz34x68gXM/wgvtsYp9nrpXbWvbVZBgnIs27ggnplzWQUrTt4LgR+pS6Xr
	DZ16vhoKw+QKbuNEpMGZ6hfsAo5Ju3fSk4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q6358rg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:53:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12105601eec.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025226; x=1796630026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEwK/gKWChM=;
        b=XLtV6sUftIpcJWCAybQXCvv9ad4HZYhj4adId9s/AWitXTcIgpV9rON0kYdJ+tzVAI
         m7bDPgEvT0SXAGfbeHo0qBx3SeXmqCNSj5gbT8sR0qJn6N6CZ24J2Lr/WCqR7kZ/Ap8j
         WH6KiSVXm7wVXHg5hjRaQu6Nmzne/9hBnbpzs9cZZ4HsDBATN8wH6a2+VpQ/deo0O9FO
         9wFlJPInMynTWDnzlnd5CVqHzWqxBKiADHxMRsAlyqDroj9iNiisGBv1RTA3ClXEimqG
         azZqeFuvz4KO4AtswU/JEsM2uEibmkZ4NU5U8ybiU9beJC7NhraMA94o7EJMZqEs6sEe
         tb+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025226; x=1796630026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEwK/gKWChM=;
        b=dfxzhdPsgnGleLyM2A6uqamQz6NxEqirKLwH82Yi4lY4Qi1q+XDCvJPWK/OkotBENg
         p+m5hG6wCs+o/5MrQ/NYlEMz3OEvSnn9yLZfRd7NGSlkowQr/SvjAsHYa2KOFmN2EZY8
         1uDtgE4iSUuNea1HtjVnumRMhNY5/KDtynkKU0QiT/dAZmRw+5uIwzMYO8RaaVV5Ny3U
         rq33IBCm4mfX72MF+itGUd8fs3InM5EMF2wKPjJ6MnIf3W0lVrh/IFeM4guqKNSIMdL2
         AjzxSSiHVrm4F0/DwbAI6ELw2rkj8fMiJ9o0Miec4aCcKwg+VR3+X4vmG9a1rsovVDr3
         ejYA==
X-Forwarded-Encrypted: i=1; AL+hErHpZe66qGA94jCMgxw85horq8RDbGaXulz55eGeMzEhnAyX/niBIP6PlTrU6u/gx3aMjfFuT+DdWO/wBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8w1TB3Z9ToWnWlk8+1i6X7DWOTGSOkoONyf594OryK+VlNidwh
	hlrYfR0k5hOQ5KvLYqR5r/op4QEPyUH7qA5MAslTvEsj05r/pu1npHFLYPWF09InGKKYiYBdfVg
	LgkVNNTkEBW8/dySOltn+0ZnlNEeGSI8pSONv8Nq/Y8ENunUrb/LaSYrn/ZhgeU5fCA==
X-Gm-Gg: AZFdTZdSOFwn90oY1XCF8GpEKmj1tBrFF9ZAC6b1qnKbs6w9Hp6OFsy9iPIwLemK2tp
	eYtCA7snSnyMEU+omCesDgbzDQ03ECNvZ2ob94HsB34BzhVZ9FkLJud1f6tkdUv4bAdvZOuBG08
	apw03+76gMjYPM+oMU4ToUKgxYVavybSJir0OsyLg3mSgc7hzeWNZR71WxrpgmLECXBMKCp+j9D
	rTww5YriXs4m0di2wSXWgcMS4Gt4wLzCjYmQRUEjbegVa1QIEdxUmoNp54Gcdlt9B9J2+s2Fpzp
	rtU3NZrtIeBcKNmGLcaSM4MPuNF8TVi6x+zhtINx6gw2WGs429pCsBczi71DWhkBiM5JR3MYTnM
	b7f2FrncdQVb3TIhAwqVgA447FIi6cK8pM9jsBdTuE3Su2TzBaqQdi/39jvP/gGy4yOa9/SFl7n
	INMKr+7JO3GVsS7O60f23knFI6rYj0Ws/t
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr20440337eec.5.1796025226174;
        Sun, 29 Nov 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr20440303eec.5.1796025225629;
        Sun, 29 Nov 2026 23:53:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm19865156eec.4.2026.11.29.23.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:53:45 -0800 (PST)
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
Subject: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Date: Mon, 30 Nov 2026 15:53:30 +0800
Message-ID: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX7wCFArf0gfeF
 xNXsCclZ71VEIZHDQP4PpAqvvwY4XsvKqiI9S5/39yT9JkMoGznZrK3pN0HGmw2ALG1A0AQVtq2
 hFLojDL4p2RO7okJ1K3nVSFHqrFdRf8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX1MQj2wLj1g5f
 picPTKJUnWjr77tLq2CZXtXB3bk4sUA5vjkTTZ6MrEd9amRcKYhrTnTOhhxoY/nymww8K3GMNG6
 fiZho+di9y1q74A/Rqn/HlsjwjW5yMVDW5kP9gLjPxPl3RT18g5HEYtNttY/FfXKw2xvzfBnN1H
 Q6qD0ZA0d3Jm1hxOHrgVFkbgRikLE3BxP6LnEzBDbfZZTQlFbfbLpn+H26Mt7OzR7VJKzJfCz2u
 r0p4pJuIi4deYtgGEwg76Yvtfeei18Qe0kMdstlqM4gwuFzbDBAznQWc3DXpmVupyuni5Dk0xP6
 srYpmBv7V9BVtIDHrNdrFJr3nw2i5d3LPeq4CPLDgXZC4MBRnWLX/B2cirFrKv9X/cCOdZFWzIf
 lSj4EUiv+wogZ5GrWthzmLIFfqMPmykkHLzuoyDNUiWymgqARjAl2H3+nYcoBLfXu5aVH4cAghc
 YbNAuA+wEi+FBjVDNCg==
X-Proofpoint-ORIG-GUID: TMTdXAsWsfinRwIo2Wrz_y301wts2FE7
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0d2b8a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=G7n33azJLpTFfIg68gsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: TMTdXAsWsfinRwIo2Wrz_y301wts2FE7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300031

On Qualcomm Nord, audio does not come back after an ADSP restart
(echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
two separate problems:

 - The sound card takes 5 seconds to come back. The q6apm GPR service
   probes about 0.5 ms after remoteproc reports the DSP up, which is
   too early for SPF. SPF drops the command without replying, and
   apm_probe() waits out the 5 second command timeout before the card
   can bind. If the card binds earlier than that, its shared memory map
   times out and the card fails to come up.

 - Once the card is back, playback fails:

     pcm1681 0-004c: Failed to enable sck: -6

   The q6prm clock controller is a child of the q6prm GPR device, so it
   is unregistered when the DSP stops. Its consumers stay bound, and
   their clk handles are left pointing at clk_nodrv_ops. In addition,
   the DSP forgets every clock request and vote when it stops, so
   clocks that consumers held prepared across the restart are no
   longer running.

Patch 1 polls SPF with a short per-command timeout before q6apm
registers its component.

Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
can mark them lost and request them again. On its own, it does not
change behaviour.

Patch 3 makes q6prm keep the clock controller device across DSP
restarts, parented to the remoteproc platform device, and calls the
new helpers from its probe and remove functions. No DT or binding
changes are needed.

Changes for v2:
- Rebase on next-20261127
- Patch 3: Explain in the commit message why correcting the fw_devlink
  supplier of the clock consumers does not help (Srini)
- Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  ASoC: qcom: q6apm: Wait for SPF to be ready before registering
  ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
  ASoC: qcom: q6prm: Keep the clock controller across DSP restarts

 sound/soc/qcom/Kconfig                    |   1 +
 sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
 sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
 5 files changed, 350 insertions(+), 40 deletions(-)

-- 
2.43.0

