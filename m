Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903190;
	b=rRxbFY85cPdglSAQJcs69L1JCOJ/kxJLpxBIok5tc+uBp9VWpghasXnl/cph5VJEPku0
	 EyHHjAp9e8LEfX8S726/pUBEMeBchhLMKLEfD75YOdORutb/upBZSORqtbJllfRTLJYyK
	 lcahe3Miiyq7Q6293tSbBbtoGvI00Q97hIb7v3WXd6HklwvGaEaVG6vjYub8TIEpdnOFR
	 +QJIRaCKREuT5AcmuoMsjvRfth2n+0K2opTDPtPCN5tB3eDe59VYFn3o6hu2t1R2OpTb2
	 zlbHfqwBqUj9pSQrF9+RiPbiMNYXqDbrFSSEVIzfUZDitIk5R2Ktv75M5p5e9FqDgvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903190;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vFItueR+f8zrSyo3xN4I0k4N4jgL+eIsSI3MPC9pJzg=;
	b=jleOdsYojwHc2IIIIIY8+ZrTACoOLTgSiPYnENBeCnTVYHPoGiVFM697+7kGVKtbwCta
	 FKlC/ktWHAHlthDXQ/aSbZdWnLvpd95bCY8bqFC+ylRL7Mb7M/H1TOxD6vEbgub1e2rt6
	 YQjOLgBu21P0Vfoxm6ij9roQt6PqY3E6SM8FUpbm/Mg4vKRKRpsCcKKhbRHfNLe6yyAlx
	 MxSwgWbANIyHiv5cEzJkicq9jmGMuOIEtGAKrfjwU7rrb2OSDiGkAmId7BcmOVEep0XCC
	 HKTLsfEUnEySj+EJiWGwAVLz0NgoOyjFGRc5bEJvXNrV1VmEPceWGOyFjbXbdYzBoHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da4aWu9m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D1F606A31D;
	Thu, 10 Dec 2026 11:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da4aWu9m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903190;
	b=hQXqM4JD5e956dmSf4it20xatuccFBdMAeW4ZWxlqS8LPFZurp00Gws6SqjqYtELoDnP
	 TetaYFLCn3pEXm075QPRcFkdsEDF+va6XiFzUlEDWvn4zDEWNuUXZe4u0l3Z69/ssgvXT
	 Y5tjG8mGiOBHb52UL2WxQAfqDv2J96K5/3GIWvm8Z/y1jvEf1ZD3gODCNTVi377vcK74r
	 sExOvGJY+Qligcb+GQMWr3Opv4kj17EqQe32TfMmJAmgcSINUWvzUMmoaCYSL0FSxlXdC
	 2mB2vbzysR8KiLUvqowinzbAvRCBiPj4o9ANUxSualYe4V6qlZ1oojW2fC2COi6ioRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903190;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vFItueR+f8zrSyo3xN4I0k4N4jgL+eIsSI3MPC9pJzg=;
	b=qQCi/C6hQ7pf+7pIkh6rJJjb4BGTdJm8E3gvvhWeYTsmXU02/G4nqo5zyrO0zvud1zzh
	 UK89MKauA4/sELZlbdrsi4LPnjey+Beagfvr6x7stYqZwaiCHp41dDYy7B942q9PToAVT
	 nxcgC7gHE3lBEwmLMo9y24uUQYPdNvEY/+ApA1p7oVG6PW2dfSJwzHK7q34d6WZrP9O4U
	 JvXkze9mAaURp6SmBSbeO+se3DQqpZVm5qJcpTDDpuGWWBK26n8U2cpbVgVthqmN3rlVc
	 RJDC/869AD1QATqXMqzKzMa8KvBH/4i947l3/zjIKrkIndWcLTD9eZBu2sJ2tMnK+PQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A581B1F0092B;
	Thu, 10 Dec 2026 11:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903190;
	bh=vFItueR+f8zrSyo3xN4I0k4N4jgL+eIsSI3MPC9pJzg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=da4aWu9mmIF4fF9yf3Fl3rRB5bpqKHfGx41Gz+EEnRSGSGtI8WkxSHVzGtE/NIkHa
	 ifRFwnl/OTeSCvsgrP5S8Vr/+Lajjw1ujW+N+JQU4dF96xSWV84Jb7eNPcwyLaLI25
	 mfEyi1JAxBJg2gqZeoTG/Av0+fVk+Is1Zltif68kB8Oh6dOTL/Wcwj6CfLBODZNlG3
	 IWT2b46zjZjDuR6oJuW9AXMR//C9I+7ehHyzMMu87qwjLCaOGXpYaehA6CdDhwwbH+
	 vUPjJGwlaGKNVHWxv9+36jcRuRzpLJ+qZFMS+6S3xFNrKYS6o49SpoMfZoKVtiIDJi
	 dioHhQ+FpmtVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04EEA51FB5;
	Thu, 10 Dec 2026 11:46:29 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Subject: [PATCH 0/3] ASoC: tlv320aic32x4: Fix HP gain limit, PLL P
 selection, and add MAL/MAR bypass
Date: Thu, 10 Dec 2026 14:46:18 +0300
Message-Id: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3LTQqAIBBA4avErBN0FPu5SrQoG2sgLDRCiO6et
 Px4vAcSRaYEffVApJsTH6FA1RW4bQorCV6KASVahUqKa781yomdxmyE50xJoPTaNHOHtm2hnGe
 kP5RxGN/3AyWKlU9lAAAA
X-Change-ID: 20261210-tlv320aic32x4-fixes-20f347b92688
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903186; l=747;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=y4kxBPGuErUBVwcFFvVuhaWUfCR5YGeKD4ukFUPMZQw=;
 b=gPAEjoVoVdtW64I5xLGXZfxGHwdbViUx+gyfX2jqpyOO8MM4bFe6rngkhhfB2OU9pyS6wE5Z1
 Vq+K9UIuKxWDg4ka1LeHd5BO45qaFoo2mkGzWKLUr+6MzOMg6PnW+Ss
X-Developer-Key: i=minimumlaw@rambler.ru; a=ed25519;
 pk=i0ApWt9Y9H+PQlEAgMFGcUuO62sOAccYMwNok0JTlhg=
X-Endpoint-Received: by B4 Relay for minimumlaw@rambler.ru/20261210 with
 auth_id=1824
X-Original-From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Reply-To: minimumlaw@rambler.ru

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
Alex A. Mihaylov (3):
      ASoC: tlv320aic32x4: Fix maximum HP driver gain limit to +14dB
      ASoC: tlv320aic32x4: Fix PLL P=8 readout and optimize P divider selection
      ASoC: tlv320aic32x4: Add MAL/MAR analog bypass mixer controls and DAPM routes

 sound/soc/codecs/tlv320aic32x4-clk.c | 65 +++++++++++++++++++++++++++---------
 sound/soc/codecs/tlv320aic32x4.c     | 35 ++++++++++++++++---
 sound/soc/codecs/tlv320aic32x4.h     |  4 +++
 3 files changed, 84 insertions(+), 20 deletions(-)
---
base-commit: fefeac395b70f9c44f5cc60a85378825d43d9287
change-id: 20261210-tlv320aic32x4-fixes-20f347b92688

Best regards,
-- 
Alex A. Mihaylov <minimumlaw@rambler.ru>


