Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254258;
	b=lNbGyVAQm+Lmk8fdtWIh+jVmbYTJy/LW2BGoIDfhaYKWBVIpjELMRx49p1JD476VAMC5
	 8yvdy8D60wkcBvBBEOElgAMQFKxN8bpYyqdhEoizw5qYdHhVcA4P7tQQxAazsnnfZ9UWO
	 MChQkdvfCqwrm0zkWDUahInzM/y1szqkMEOsPfYeu2CWmTtuhhafB0SqT5i0Tmw0xYbUN
	 3wZTfD/LvdNTMPbOJfv9X/sSjI0ByRv/Bs6pmuadv9KGcDXpmCE1tO+pK8CXSD9RzadY2
	 zTl5D7/Shxzzmg49gp0fY9LFE8IAlxT+X3vexH+xdbsefrKm7P8LcFGGM2PGgfUOCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
	b=yviGfWs1XVgO4GNw4KaeQbZ7yNVWZqLPBJ0qGpQIGr0X69XSZ6zbiS/u8b5W2fRS2fHF
	 RN8KKYqGOoG1Gd2ht5++bBQ7O3KdoPbOR8rrpVOWfOWhex509Bm0vf3rsGMnmhoBN+WYL
	 9CkkARoDQf3CaMGJ7ZHop7jK2YkUKkxIXGhsWuh1Rr5mE6bAxK+mF/yDmpWYuo52LSojY
	 ojHf4BK8D7xZV6JRjkrBG0LD2VJmfcl5yzp16nJ1tyImEC3eriQpk1hV8/ZHIqhYRcQUr
	 to1H4k8O5gQs+u8VcJ/hbpSh71Ehf9hy4/yxrT1l+Gp8f1q63cglmvjIyLYjZEe0szA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6gtRe02;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hinPVTq2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95928606A329
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 13:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95928606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6gtRe02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hinPVTq2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHYdu633958
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 13:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetP
	foFeHqJU=; b=E6gtRe02q2K4MXoDfmWCtqSCgBNNg7upqv7n9xAT0xFEV+bIUqj
	AIyh1zaKURsofGLOzgfSqV4e5ptVY0CRjkEetSz0HREAHwh7QE1h7DpIh4Mk2tqF
	vvkcf+v53ErnT0CFfnj3anT6m2cfA7pGGSj8KoqIw8HWVk3D0GFLWrApGZt9bTC5
	CmuXpFTnCcE4lZjkT7Z7X4P6wXtYVeR19j2pfIgem/v4zDEGrwo4gsfthaY4+e1B
	juFfeQbxQeQsP/RZtBSxZ3brUzUGU20mrz6Qef+NfxKJcw26ZkhL1jr8HtwNDoYS
	fuZuupp0AnOJrHedJAb4PqFnRVhDNfnCGag==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjb4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 13:17:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5560130eec.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 05:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254255; x=1797859055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
        b=hinPVTq2I9w71NsNfcXMK0ul+SrepDmBA/7ME1NS2HPCiZr9FkxyFzBSNEjei5KXWd
         p5pW/NIoRqaIWAmZ+5GssC3A/HY+41mhdNg+38eYxOMqFrVP4lx8QFVrnpyXWNRgsADb
         XahlywZqm7froRpik6G/xeykUmWJmvSwtllWmiSWkTBY4nylX7L/w+Uj7yMhZQXDzPKJ
         2102S64hMuPFW1uxXMbqqfP8Mbu2AWL/1oZ48/CyE+y4DYqQvAV4MhEFTaFsyI/TdUJO
         3dejMOi4Bj52DzUxIEcDjbBM+Bgd4qmp/C73C5T2vQYlQCio3xO3tK5sCpYkrxKlUn62
         sIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254255; x=1797859055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5cpjwOqB9td+Xl/abJHolPo+t4w2QKJetPfoFeHqJU=;
        b=GFleR1E7ftHETvISRuXLvcyHISmOr8w1scDDM3Cqc4pIV/7g5rYOdMXBQJmC6JvLrp
         5acizpyKjBkeM173xOiu/FPKl4intb+Ct3Qmq5up9GqXa186Lmy3br6KKJayHvMjhTQ8
         nLkMKziD72qSLvsehiEazbuWru4N5i8bO1oY0hKOl0cegG/rpXHX7J3fPS1rsjTNlW/I
         XK/59KT8TEJ/9ySRA/H0A67nubtZF/nYJIi7Ekl0rjaOAoHUYyh/DOsfPTt7VFfRY3hy
         zDA385EkQlmW7xSF2L6LvFgQgMssX9sl1mwVQ4mo/evsBFJK85zRQ4nBkM7OcmrHBqha
         bSaA==
X-Forwarded-Encrypted: i=1; AL+hErHPkoR3i6HM0iKmlSmCk+aJJ33Q8E5WNpkkTKghtXQzc2pFcEi9o8fcjJ7SC2qlYRLrBvXUF2RXk6u0Jg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsrv/BdQY7MhxmIdRggNug/ER6fE6r0FTADQtfkUvijY5CxZgd
	WriZvjmSoWzJnzBM42P6jwgum7sy29bKd77DOx4w0o2nnqV9BVFKaHFblqydu6vitj7JXw8qNIZ
	hspyjvLSKKia1pfqaDQkRRLqbxm8ZWwPQebmoWMS6LMlrqsnRV9O6TyZhY1lT5qU7mA==
X-Gm-Gg: AZFdTZeuhYCU/qzrQ7ddJ/wsnwBtmutzc1Ww/5DQyBGNziclGJnni7cOL6/yMvg8/v/
	dxnUTZRAo1ptuhHenKIU0q/QQsKOKh/XEw2ELJuWfta3m1nAU5+FZrcH7OB6nbVx5q8FCH7w0XX
	6iXgXpbRRsclEa47TKt1qNKPmho6JWc2Vc9poYDQ0kw9rnGx7UVF2sbTDAYODLEmV1Cxh74wS3r
	tIiN6spu3YXmz4l1eZ/jOc2+kwWWyV9eFWXit70blrhN/kUAjTTyRa9FMcVdN5t6xc+hrNMv4pA
	thw4FkUPbdjHoGmfkGVxBgZSxA1sp7mE3I89DcsoxG61G5sw38vJgqjqxruqobEqQnNtPf1gYiX
	8Kf0NUDlDAWiK+eifJnxeD4C+qvujYReSZr/qkK46cbebRmvV5A8NYaRMIJRw1R8oQ7+gD88ORP
	DH1XL+OC8xevjycpjWQ+PcV7czWBkOZPuBRVQ43y5x7JbE
X-Received: by 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr9250437eec.10.1797254254890;
        Mon, 14 Dec 2026 05:17:34 -0800 (PST)
X-Received: by 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr9250388eec.10.1797254254264;
        Mon, 14 Dec 2026 05:17:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:33 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 0/2] Restore LPASS SoundWire audio after an ADSP restart
Date: Mon, 14 Dec 2026 21:17:19 +0800
Message-ID: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX8wAJRcSZt6Bv
 MPIWYsgCtvnobGqMmhrPERtHaZYaAcPNllhnpWb7U1x2FLybuoa2gyiyo7SrTXrgsPWAj3lpysB
 eav/NG2DU5T5iPsgN/kdW5lgxGP/TZ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX7TTrXr77fdCI
 UNo+zO+AlwRGpd4C3bH42pjAG1VN/zslTbFFCx9ES1CArrLRZb+fZKTbTUmkM8I5MdsPwTBur9r
 1xV+l7x1ikSHT+Kp37GK4FFC3Cv43ujvWixN4opvgmK79k4rxn/0GYf2WUDcAfZ0+a+9C8C3kfJ
 LmNSZqLPqxzuqz4/4GNDmubBSn5AWzMihPYyw3HTRdfy1vCMApCEHM0jbmbsD3XNYHJcernxL9d
 c7X1RhD3s9kWdswauCI4CCfIJZedxypSULpXytLu7216BJvJN+Jiuy0+PlqH7hbm+DNlCUf0REi
 R/p7XTb3DIkKZu0OPUynShXilPLjnjPhrA+zEqgA4Fjia5RXWw19ExxFO3GjHeasZuZmTRKbiAm
 1uYpOnUX6vj/HGHBWZhvkiRcc3HD/uGO+AhjtGwM5OgFzCGGFGQKqwFT2O68CM+cinmS1CYNmlv
 /Box3yIQ+xnfYrqjF3A==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fec6f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=KxpRO07kI1sQQOrdmhAA:9
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 4hJyOAyyZpbod9KekYmBtmM4RF80FcA3
X-Proofpoint-GUID: 4hJyOAyyZpbod9KekYmBtmM4RF80FcA3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

On the Lenovo Yoga Slim 7x (X1E80100), the speakers stay silent after
an ADSP restart (echo stop/start > /sys/class/remoteproc/remoteproc0/state),
even with the sound card back.

When the ADSP restarts while audio is idle, the LPASS is power
collapsed, and two blocks that the speaker path depends on lose their
register contents without anything programming them again:

 - The LPASS LPI pin controller. Every pin returns to its reset state,
   which disconnects the clock and data pins of both speaker SoundWire
   buses and drives the SD_N lines of the four WSA884x amplifiers low.

 - The SoundWire controllers. On resume they only exit clock stop,
   which can't bring up a controller that was reset, so the link never
   comes up and playback fails with -ENODATA.

Patch 1 makes the LPI pin controller keep a copy of the pin registers
and write them back on runtime resume if they were lost.

Patch 2 makes the SoundWire controller detect on resume that it lost
its state, and reset and enumerate the bus again in that case.

The two patches are independent and apply to next-20261211. For ADSP
to stop/start fine and audio to come back at all after an ADSP restart,
they also need:

- [PATCH v2 0/2]  misc: fastrpc: Fix dma-buf use-after-free across channel removal
  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

- [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and teardown UAF
  https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/

- [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
  https://lore.kernel.org/r/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com

Tested on the Yoga Slim 7x by stopping and starting the ADSP while
audio was idle: the pins and both SoundWire controllers are restored,
all four amplifiers attach again and the speakers play.

Known limitation: if the ADSP restarts while the audio path is still
runtime active, i.e. during playback or within a few seconds after it,
the LPASS is not power collapsed, the registers survive and nothing is
restored, but the link doesn't come back either. A later idle restart
recovers it. Handling that case needs a notification of the DSP
restart, which this series doesn't add.

Shawn Guo (2):
  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
    collapse
  soundwire: qcom: Reinitialize the controller after it lost its state

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 99 +++++++++++++++++++++++-
 drivers/soundwire/qcom.c                 | 34 +++++++-
 2 files changed, 127 insertions(+), 6 deletions(-)

-- 
2.47.3

