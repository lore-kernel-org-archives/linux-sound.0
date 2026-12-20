Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757849;
	b=1ufxYGkzw7oKyA7GS85sPfrYPN0gdWnSTgyzBbCQnptUHVtsj2DbvKQrmxueuz06JGbw
	 EWz9mG5vd59ltPyW/9zMAuIPpQcD5rQHzpeTBtgO0WzjVFAmMJ204HEefzDuW4T6NOk+I
	 T7so8tQL5FPB96k7WpErO6Rpacpo/inYap9OF8Ejlvi1fp9CeGndxyuMFGACdbGpcK+Ng
	 2HU37H6Vsm5UPfKCxIdVMvkgjC5d551yT0pAwphncvdYRB+NGJsW5VgBB0YlcpG3F8WDx
	 VpRWrQJbavpy/F91gpX4imtNXN5ivFkFtcdfLfH4DIibuBz6P80p36+4J0boCk0O/zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757849;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7qIo46np9eJycw4JaqjoQAwb3bP+b7U1yqR02RR8Cos=;
	b=oW0oUSoRdDqSoRAEM/QqBBeGMceSwoKvsCaEp7HHEfDOom+4CwVm98gGWnKauT9zdHLo
	 TExIpHkNx74SWhc8imqneRStUX8XllSuJ0mEBaVzPyYTBemz9K3UWlKNjIU1Og6HMUnQx
	 QV9hZOKhSkwS/ZMeecFR6M9qDv/KhHCez2lJ6JdejsewyinQTgCIrG0mCqZ4os/pTZ2U8
	 Pum+voa4zCsxHvS2xvey9AVW2JufsKMoqxzWt8P+e7ZpfFicx9eL/YuNOfzPfOgvAWlGb
	 tDBNet7xv9ZH48GbqOf1T9X1t3M6Stf2FigUCi2rrAr0uYLkJ0S5FcqQ8hEBHGfg72Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ0Nh8Zv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A02E606A336;
	Sun, 20 Dec 2026 09:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ0Nh8Zv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757848;
	b=P4i1TxQ4LXwGhinQAziFo9CTSJYSllCr2yVaXLakPMPAmfein4vmc+doFLRmoxEFrNcV
	 gvde/8qsz0bF0TzaSQIdC227mK6mPfvbWCgX2xCi06KVhPE8+R5tMvVyq3sBvY9Hm/HUx
	 EohRNmKwqaW58yFjeAucMkn6Bxn/blEezEpj/HZ9bHW5MjS/qp4PfbkGQEVmrywBaxhQu
	 PpmhS2kyFJlBgYj5+s7LEASPIBKd5tpiVUyDj8u5fod1g34yxlAUXOSNUhHSVVxLFRhRG
	 bxry4cygC5q1GRk321l/N6zKcOItfnRswSLl5ngD4uwjuwlbjHQpK3U4MTUOF/vdW5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757848;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7qIo46np9eJycw4JaqjoQAwb3bP+b7U1yqR02RR8Cos=;
	b=O+fe0ICFZ49i6LYR2JyCnZVire21N6iiUrPfTob+YVzr17SA+D+MCW851MsIKXQtkKSd
	 14Bd7esbwGrszVKW2t3xAgNgzqy7gQOPdselu+MSBMd1bpr8AyP9uRYlDSQxfYCn3oecC
	 pdUlxx6SLJDnN2r/2tiyjpW4ZDZtCeS7JzkhNxVt8m+WNA4+ZY6JCo2xf4E1/aq15HNHO
	 K3fuHkJJmEroYI0q7QnI3GJMo24gb1qS78xVlCLdiDhFlx7tbKnJyC/ihApxi4cxBxZCh
	 ZEoL6kPf/lWSRsR+0tCdyCtyaWpEyILz9ZJKyEIqzyxTrUhHw58k89FteC87BqQ4Hcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CE2D1F008B5;
	Sun, 20 Dec 2026 09:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757848;
	bh=7qIo46np9eJycw4JaqjoQAwb3bP+b7U1yqR02RR8Cos=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VQ0Nh8Zvt8HDlyvITc4zHeFfsNu1nBpmIAdzxrg3L26ZZkfN75ZvV6P0UhpCVYbqQ
	 ue+fZ6XKNUnEhs40PjaFPP+lD9Qb5o1IR3RLddUf0/mVQsrtPxFrMdvsapbp8cyipq
	 TKIy5r1F0oXyGm7PDj/1sgnMNy1/Z/NrbliO2dMeg9Dp88s39TE0ZxyunUWtPmNRAP
	 ZuLIFf/T+lBeypQs43rD3z8VnZTXr9UAvKB++7wtx8BFLYLpXmzHb8YrakSV7F7Q24
	 ym+Q9aq2bH6b/qwRkLWW8IzNhF93A78xjLalu60BoCd09391NDsN8reVP+cClbU0Qo
	 NLd3Rw8jAhogA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8B2355C14;
	Sun, 20 Dec 2026 09:10:47 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] ASoC: Add Maxim MAX98505 speaker amplifier support
Date: Sun, 20 Dec 2026 09:10:46 +0000
Message-Id: <20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6DIBAFf8XsuSSICOqvNB4WWFqaqC1gY2L89
 9La4yTz5u2QKAZKMFQ7RHqHFJa5QH2pwN5xvhELrjAILlQtBGeYFssm3Pqu5S1TTe8VGU7OeCi
 bZyQftl/vOp6cVvMgm7+RvxHptZajfGpgMBGzyzSFPFTcCmM1ae07lOWxdcpho5HLrpAn7Zw0J
 CSMx/EBtRInt70AAAA=
X-Change-ID: 20261220-asoc-max98505-639f6eb0edbf
To: broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
 conor+dt@kernel.org, krzk+dt@kernel.org
Cc: tiwai@suse.com, perex@perex.cz, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757846; l=1213;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=aQByxTKqCeQ2zf+JEk466m9w3tWxBRiR95DK2P7tmvU=;
 b=ygiCOkK95pwVaWRD8LUeaPqWHGdiPqSncskefSDLV1D+IB1lbNiiszbGBKwS6i2NcLxkEusxK
 BvwZdBm0xHrADniuWmA6krDIsCCDNTjRvEJhaAsaZZmtJynC72Lvhb3
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Add the MAX98505 binding and an I2S playback driver. The amplifier
consumes BCLK and frame sync, accepts an explicit slot ratio and
exposes a DAPM-managed mono speaker with a volume control.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      ASoC: dt-bindings: maxim,max98505: Describe the speaker amplifier
      ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

 .../devicetree/bindings/sound/maxim,max98505.yaml  |  48 ++
 sound/soc/codecs/Kconfig                           |  12 +
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/max98505.c                        | 589 +++++++++++++++++++++
 4 files changed, 651 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-asoc-max98505-639f6eb0edbf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


