Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798788025;
	b=hQMX9CHk++iupYIDzty0S2NQUVKzCwZEQy7yU9jsBBsKo97QMdTYbPzkci1iWLZRsUW3
	 P+4vGCGXD2ZKdi1TUEdWVGiwqNqBPkMNJ5h7UxrKmYVSaJCcdqAH5bPlWzCJdsf6nl8Rt
	 50NO/GO8fKjkB7BntJS4PBZzdnHLosxJu2rfxVLOI3eQB8zc0WcaTJgCNqx1dI8K9Jz3+
	 0stOvug9vh04WiIh1ihLc8uKY0gnKGnnUvg2ULglJdF2z+EVPRGufHwSWIxLOgzz6r87t
	 H+leqyTgVWE1zL+hmCWHZ0v62j0q8t8Y9S2AdGrAMO3MExfETYmDRu981LpP/wgvNsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788025;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s13mP+zjZdF6Ugw1esXyClxsLpr9pD7rmZSqrhRscoQ=;
	b=JWkErsnkaEzSMUYxh/+f1Qa6jG201+PJ/76QdRRs2ZNK8Jyi3u2mD9RL/cq82n9DpW15
	 9XckJEhF6pPwKwsBCLFpfvE6w6xJhbFUcGzFoao7T3PkbroyOT9S810OQy9NTwFO8UUVC
	 3UPiBVk73r8g5BvIs+Qe+d/t6BMVQ1/Oasd9Kfn9/xQuRsdXA4lKl5SJgjtnGaVmMKFzT
	 q1u06+ENf4dHF+6xNjz7jsydt4CHyCoV8TNP27u7DzbA+lrP1TpRCI1mwLBBEBcYCHWVB
	 RBCuQVtBsxBIbmsmBr6Qk/wTpO97mDuvE4FmLODoQC6PrZEEh8OZBzcYEzLKrNF8oSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2GbYzqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34EE606A688;
	Fri,  1 Jan 2027 07:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2GbYzqE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798788025;
	b=3Pw6uME//vFChsQCB2BvqzWgOUoV3/Fm3HloUB54F49uCD7PnEKhQnDCRzUmc7cznr0A
	 OYXwJHCQKJOmQNWCm+lsnPsoNKIrq3c5Np5dLNej5f8H/wI2RpegUu112b9i6D3sBTKUs
	 NOuzpLGS4dNlwORnCLkXCYNBBHcjuviEcu1dYUC2gvm6NFnTgN+nVjzgfolnSK4+l48Ls
	 4KwESR09q2f7ihVtJgOcUTDw27QPJwDlvTVrvvoGqNu+N1LTrjBaLaQAc5QFXLLgB6aZX
	 fxquBDcPy7L4qc2Fcq4L1j5W/SbgjwJDt1eEnfz8D+zIAl3DUEEKDgGEZkM/RfWrPng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798788025;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s13mP+zjZdF6Ugw1esXyClxsLpr9pD7rmZSqrhRscoQ=;
	b=Bw7/OAND4QEntuzMvTR+pVHUj+Zd2o/c2HF0ZqccsX5cnU+K/EGjfXWnH+hsIWQgP4aH
	 Fe115StR2kL26XE/kQJuTNxQ9nRDZui+YsbTfc7zzNxrJ0Wn86r3I44KdzwHMB52rcxkp
	 jErj3H8u8+Lh+rOYjWpoVSzJwzCSE0VvLIUOapkYqiPDcaStP04j2tIbqM7svQXIwhMc+
	 GOyQMfV7Z6H6ejJoq8aMQL8kwKEDtidVqCjbUPug0XqzDZQOkozsL6m2YtH2VpTwxJAFT
	 sxjI8XXO5lX1j0lvjNedMdmkHlucAKoHN+KfQu8ZkL2ZzfHed8vP7uDHHvwoP0II/og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 335B61F000D0;
	Fri,  1 Jan 2027 07:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788025;
	bh=s13mP+zjZdF6Ugw1esXyClxsLpr9pD7rmZSqrhRscoQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y2GbYzqEEq/gKPd77aEm2Xh+JinfmzNz7SXhYF4tEEnRd8tndKuTEvSgNPkvDA6m8
	 qpyXbVNYAikQSQMKmUOnH0f1nKPsehJb989ow6Bj2h7hV3F3qAjYs26fB1lZh4IFE8
	 fgzHOkbfdV00pLoPYhmgKRTVcFK/ZwwLabrFVWOrPzgzgAmPEVnkYtVBM3PXT40ePE
	 5cp5TJxI1aZBLO5pl9SDHl9L3/KqWzJzHw3yVvg/vN5/blA+6l49b5149eil3qKvcl
	 LphzsAxT2tdpTDMRZyRa95NBY7snUsfbbhysxjJC/btGx4JIUK/LQ5jZtnE4b8raba
	 dBjuP0WsYWqQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B24B75501B;
	Fri,  1 Jan 2027 07:20:24 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 18:20:20 +1100
Subject: [PATCH 2/2] ASoC: mediatek: mt8196: Turn off the AFE in system
 sleep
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
Message-Id: <20270101-upstream-mt8196-afe-v1-2-77616eb9d3d5@retsim.com>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
In-Reply-To: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Darren Ye <darren.ye@mediatek.com>, Cyril Chao <Cyril.Chao@mediatek.com>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Lewis Lakerink <lewis@retsim.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798788023; l=1503;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=5ML8w6mzsCLxxmWcAhxaFBvXptfWi2v9tiXzWr6W8tE=;
 b=frLy+g+T9JKnD0TLNRePh9reNDvdB2kEUHnjNeDQmxnSifCK/TKrDI/95aY3ziWT455LRA0+r
 +SfOzBaREZ+Bi3+6/K68xMYhX9Z34TaB81uF9kReZZ/+KhbD8EZqRdj
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

An open stream holds a runtime PM reference on the AFE, and the PM core
skips the AFE in system sleep because it's a syscore device. So if a
stream is open when the system suspends, the AFE stays on and keeps
requesting the 26 MHz clock. The SoC then can't turn that clock off in
s2idle.

Use mtk_afe_suspend() and mtk_afe_resume(), like mt8173 and mt2701 do.
On MT8196 they leave the AFE's power domain on, which matters because
some of the registers that hold a stream's settings are volatile, like
AFE_DL_24CH_CON0. Turning the domain off loses those settings, and
nothing restores them after the sleep.

Fixes: 57513aabfe5b ("ASoC: mediatek: mt8196: add platform driver")
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
index 1194f0557e..e29aa46f2d 100644
--- a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
+++ b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
@@ -2283,6 +2283,8 @@ static void mt8196_afe_pcm_free(struct snd_soc_component *component, struct snd_
 static const struct snd_soc_component_driver mt8196_afe_component = {
 	.name = AFE_PCM_NAME,
 	.probe = mt8196_afe_component_probe,
+	.suspend = mtk_afe_suspend,
+	.resume = mtk_afe_resume,
 	.pcm_new = mtk_afe_pcm_new,
 	.pcm_free = mt8196_afe_pcm_free,
 	.open = mt8196_afe_pcm_open,

-- 
2.53.0.697.g625c4fb2daa


