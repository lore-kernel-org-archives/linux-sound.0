Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778456;
	b=XjYaKGyGk11Mi7n9Y9ZjT/ZSyIAsMwPgd19e6268g9aa+0KlLQX7q6ZM5Q2dip0GKK/B
	 Pg4cyJgQVRDLdjJGVBd15XkQF72lZItuPA0sOOr9igw9LxivDoFjageAWs8h5//UO3o2Y
	 D3K2BGj3DXa3llzza0TPJG2jra7m0wEvZTEE/tbMwgei7RNJW1p2jq6vA6+OMZYQ3E5bT
	 iXtPTuDfddn/CbcqZNOOVsP5d3EcQsnj1G1TBWLvNr+dBvw1tBZAArGMzeUn9ZNOngFjQ
	 Hz+29074xDTx3vY42HvUthMyWo33uYS4hSO4bNA6X34Rsc9AE1qkGfPn5OuGoM7iaxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778456;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=UcYI5Gw59hy2uKLRB6/vLzeqJaujrRmx3bNrBFcYe/M=;
	b=qWvxmO+fkhrjs466uUMCEzrWwCHSfhDGEdiz0J2+LumdWrivG4IW4SoSF9CK0Ne7MEfK
	 /BdSz0C04YU5QalGKvs/+hl+UXfxUWrX0WZnIdYXK3ibbDqWbZSzxWHZjH6G8XOuonD72
	 aWVf2cBZbLexCAPXSc4QyC339ylCet7XlUPaRGN2stj6l5/jdMhO5HWWmxXOK6rwn4Ip+
	 ocVvhe/HMGgh9gq4y2RxWpUwck/aA1QrUjCwiTcB3mOW5/ld0CYLm2luD4Qd36ivciJPh
	 KJ2OjBzKYQMoOQrdLIRjnbd0PiKQHVdk33ouOeueBdoyT8OWXIrBq9r+SWgPqReBgog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Grd7Dx0n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF94606A6B8;
	Sun, 20 Dec 2026 14:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Grd7Dx0n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778456;
	b=ZK+Lb1TTbtHYWMj7zlnY2If64NKKEZ5yZxWcMQFWTVv5BW8PGlBAnek76JVHBzHbhKMa
	 NVWlWXCs8v5YB+ijvIcUI2OrPlciJghhIYGLwRaGndJhjzcbct4UoPFuGgn6YHq8rAPgV
	 w+folQCZ7ugam30RliKzqDBoNMS5PgcDt/OYNH0/x93QB+JzoTpnUjzYFreELTsY3+xk6
	 zEbxrNwezHUqL5RE/PJe/0/qqNSmef7u+9MN/Zh7iJGDhuolCjqEVizbc842NNhYGw55i
	 LPltCTp8Fah1a4zX47PumCfSB8Lmdw35S08HU2/H7EvnJmXJ1elYluqi5uNvgmKF6rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778456;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=UcYI5Gw59hy2uKLRB6/vLzeqJaujrRmx3bNrBFcYe/M=;
	b=jjV8Yt6WMDf07kow6HBlTH8nyJGpqZ9DjGSUJxOuScICpCWQClGqW6cL7BGeEKsExuUL
	 pen5MS5W8BH+WJ+IgPY5RH2OzFaC3MNvGKAuSlYsMftzolM1c5ug+Vtyv+/yd22CN6U09
	 4rEq3M8yt8r4zRuGtYQRk6mbI05kOl3lT3k54OYodmz4IcCBai+3WImfVPW9BMfUghYEJ
	 Dy8OC46ON1mtu0eN+I8Sf4N3lKS76eWZ+IYUQNQTffpa86lmEzuObBmUmp7pwb4dfo+2c
	 3CM6OxtNsPoZkxF6Myo9fVcLOPtuR+Bt7Qyh+Ymc+1tKii9KH7KDGDvs/G2afurwqVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DBBB1F00AF1;
	Sun, 20 Dec 2026 14:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778456;
	bh=UcYI5Gw59hy2uKLRB6/vLzeqJaujrRmx3bNrBFcYe/M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Grd7Dx0nI+04ZeCl3MZ7JtJMK3l/yuBDnWWgWezyYt3yrylgC7HgzJ6Sla5aNAAGd
	 QyxQt6TYS7ABy7Qb/I+JpJsGcuGjrN5zyodU36qDDJvPXqJoMGvgVpNSUPMNu86wEl
	 npIS2Y9G//8nR8bKHTh2RWHp4Hhqb36FCpR8NeyD4UQULG/vGZDCgQNgzncFLelQCM
	 zbj7ZWknIUuWfPimLT0A+/wTe7yW9nE7cWmESupDMHObam1sfR3rHLCeEGNtHpHyuS
	 GEK9mmqwrVl+K37nISRMZhbXAa7VkE2eYdnp657Zn24bfwsmejjdzWJHJ390oWK6FY
	 qDVp7zjZyqZFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C5C955CF3;
	Sun, 20 Dec 2026 14:54:15 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] ASoC: Add Maxim MAX98505 speaker amplifier support
Date: Sun, 20 Dec 2026 14:54:13 +0000
Message-Id: <20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQ6CMBREr0L+2prSAgVX3sO4+G1/oUZEWyQaw
 90t4NblS2bezAciBU8RDtkHAk0++uGWQOwyMB3eWmLeJgbBRZULwRnGwbAeX01d8pJVsnEVaU5
 WO0ideyDnX6vvdN44PvWFzLhIfolAj2caGrcYaIzEzND3fjxk3AhtFCnlaizSYmkri1IhL+pEj
 pS1hSZRwGLvfByH8F7PT/kq+/NzyhlntcFSSulMI/HY9uiv+zQL53mevxtl1cwIAQAA
X-Change-ID: 20261220-asoc-max98505-639f6eb0edbf
To: broonie@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 lgirdwood@gmail.com, robh@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778453; l=1264;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=fSUpYvL9DyXZRUCNh/GRKIzsPbfUB6kxfQ1bjHzXq+s=;
 b=+KHW2aynRqVlKuYMdszqnFkHN8h9K4YMpXA2ywlaPeAdCiw4u8dAViszqxUi8OHgGA0/dWN5v
 v0mx48pj2ZxA+sd+DERXY/xFVjsfyViYmvSkORO6TP5A3LGA+ceZ3AG
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Add an I2S playback driver for the MAX98505 with a DAPM-controlled
mono output and speaker gain control.

Changes in v2
- Describe the supplies, optional MCLK and interrupt.
- Validate the signed volume before conversion and accept clock release.
- Separate DAPM locking from power-up rollback and name the I2C ID field.
- Link to v1: https://lore.kernel.org/r/20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com

OpenAI Codex (GPT-6) assisted with review, code, commit messages and
local validation. These revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      ASoC: dt-bindings: maxim,max98505: Describe the speaker amplifier
      ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

 .../devicetree/bindings/sound/maxim,max98505.yaml  |  67 +++
 sound/soc/codecs/Kconfig                           |  12 +
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/max98505.c                        | 598 +++++++++++++++++++++
 4 files changed, 679 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-asoc-max98505-639f6eb0edbf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


