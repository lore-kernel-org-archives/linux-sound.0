Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224729;
	b=yaLQL1ek6BI1/a9DaNrjQSXGN1X67ziao0zaWaEaxZ0WuiQ2SNxYFEJItk1wmUnyIjzu
	 viTizRR46JF2e0+grsbQx6gyj1OJHHuIuHzRQG3fU0NWyueTJjT5g3W0iDl90zT7C/bHG
	 9HkwV0yc0xkFFr4qFEgV6j0RZ+IG/s8Q9fIF8b6MW+7LJYY+lrnFUuP+n02JiBsJlt5w2
	 Uk06KS4V9IBYsVbN/RD5aq/ss4Io7K4AgKocXocavLgDYot0TtzRLcJGYi4VojF+UY2ua
	 fjw3aTrWtHs6mcIUKs+9X7sytanONFj9MlGly7ZkfXNBrfP51bxkOFuG1meJu2n8aVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6yOQSaKyb4uqSfxAus/30rc6+P0JBfSs8N/dTBxeGkY=;
	b=z1gFS0BPVzM/7qmEeY54PDudx+eP21DknOWS9GEpjFMcKe/HTWAe6voTMnCaElXBUDg2
	 LLofa74YyiG7YUwLo+ICDBGtLyUCPqxfLoP3U9Y7XXA+eCY//gdKvR0v5edohQYPyboGr
	 DJEVardji4hkKFLbTr5iiGA3M4NNZSAwnrxBsRsuzf2P0wZgNk/WFByQCAOD30Nf/WqXe
	 jfqi42I0BAS56F4dV5L4tJZh/e+LenDoYrOQHvjjOzq4fsqm7gjBnJZeDYiVGyQ33iMtx
	 20Y0zk90vaC2+OjZO5uKxMuM8FSbMINcNO3udFY78pD6FczwYFvfyJlWuwxIQcl2DfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=S3AtVdFM;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 662A4606A327;
	Wed,  2 Dec 2026 15:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=S3AtVdFM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=6yOQSaKyb4uqSfxAus/30rc6+P0JBfSs8N
	/dTBxeGkY=; b=S3AtVdFMGOsRFriGQzxnY6vjlfnygdlTDm7BrAFd0LJcMKA3Ll
	rzHBYgpLutAoUFSV7u/R2J/O2AnZbzNVQgIUzmQdIDNhtWKcwVRvw8x4RvV50W/1
	fpJ7eQl5JD4KIOsCmYucjRTOy+mkmfNj76HYYYqGcyK8u7DGtOlxdRKmc=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXDjPPNhBr_qsdAQ--.3416S2;
	Wed, 02 Dec 2026 23:18:40 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: sound: qcom,sm8250: document widgets
Date: Wed,  2 Dec 2026 23:18:39 +0800
Message-ID: <20261202151839.699832-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <7b3b306d-ca17-46db-8871-94df0c6a7509@oss.qualcomm.com>
References: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn> <7b3b306d-ca17-46db-8871-94df0c6a7509@oss.qualcomm.com>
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
X-CM-TRANSID:3pYKCgCXDjPPNhBr_qsdAQ--.3416S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jw43ArWkCr4fCrWfXw1xGrg_yoWkZwcEka
	nrW3Z7J34qyFZxJrsxGr48tF93tay5uasY9ry8XF12grWDAFWDCFykt347AFy8G39Yyry8
	Gw1FvrykCF47GjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbVkYjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVW8JVWxJw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU8WxR3UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKJcrgAPs9

Prepared with an LLM assistant; I verified every claim below.
Srini: NAK accepted, I withdraw this patch.

Auditing the DTs: "widgets" appears in exactly five in-tree DTs, all
msm8916 boards under qcom,apq8016-sbc-sndcard (grep -rln 'widgets'
arch/arm64/boot/dts/qcom/*.dts): alcatel-idol347:278, longcheer-l8910:271,
wingtech-wt86518:57, wingtech-wt86528:98, wingtech-wt88047:225.  No DT
using qcom,sm8250.yaml declares it, so you are right that the patch
documents a property with no consumer under that binding.

The consumer is the board I hit this on: a sound node with
  compatible = "qcom,sm8750-sndcard", "qcom,sm8450-sndcard";
  widgets = "Speaker", "Left Speaker", "Speaker", "Right Speaker";
That DT is not upstream, and qcom,sm8250.yaml:157 sets
additionalProperties: false, so such a node fails dtbs_check while
"widgets" is undocumented.  The binding change belongs in the board
series that adds the consumer; I will carry it there.  If a real
consumer under this binding lands later, is the acceptable form
documenting "widgets" in qcom,sm8250.yaml with that consumer's series,
or only in a board-specific binding?

