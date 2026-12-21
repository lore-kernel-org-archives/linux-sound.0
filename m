Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859649;
	b=0Zfrvj1Sd6NlaoiBsSAI+2G2tfKAB3YdvRVdjxpi90Pg7TdkqF5Weva2YLcIiAZRo9Th
	 e5Cq22vTckZwVFrPwgp4rW/UgQEVBdqGFGMis2bqQhnEny5RE/MCgVWmuKtlwNxH730zw
	 BVfPSOggGRXcDuQtehiJEIG5auxj9sYUXaTL1f2uZQDvxpzToWJdBhXYEAqQ6N5thteAs
	 QML5bAf/roOsg/ARe7zhkdug45ywyjoRtXoIbAsOwRl/Y8H9xnHxoVbt4Gwei/3WcuW8Z
	 dMC5bbuTjK8+Bu8tujFV/4UJYn4VcAMiympnU4kA3ynKLNVXK86ru66lfW+NycNShXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859649;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nOHfZ20S7JojkTNWQ5NEBSDFGfkP0DfmyfWWXHrTums=;
	b=dRNOf8FAm8IlZPoLZIMTCOh/8mArszc7G+TOB5mn73McAqbdzqTrFjz7L08futpMoFG8
	 UFo4GMh1ES4u/G03lkXdKdWM7stOuM14bSWP7teZJUe2PvfDH2f7bckPda4pKYVavk9zq
	 cm4LzHkF3/JsKXt5TdOKIjwhfNf4RLV61jm2Z5T/BxtwhrOCOKD9nM5kKjEv7cY0Bc88w
	 7Y46Dgp7zIUjzDH2Ouur30bAhVju8P80ZCjj5Shn8JHJtJORKlXUPmddlVmxrvgB593zb
	 g2pYEJZDN2yiRd4xhZWbZ2lMtb0ylljKFFpfTqon6e1A0NYMQ9MNgI0C/mlOFdeTHmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV874mye;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18C5606A6A1;
	Mon, 21 Dec 2026 13:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV874mye
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859648;
	b=W3UHWtjR87OPfVk5cvlHN36/8ZoUiAavf4G5g/mR9dC8JAGftVZgzibleWoURK+9W9bV
	 DcAca2kEdLHMk9fyB6vowGYh5ruYiZg4Th7hAAQAMyLZ6q/ZTQ4YhaoftfR5JmK7m5gpP
	 Mbpkm1sQ6iTGUeaJEYcA06NLnDAfKNR5i1yjbW1ZNPAtNYFad744vDqe12MwLABujv4CL
	 fWc8OiN5LGhMbN0iURFHTJvysCvs5PrCwqiVIFckp9K/TlwLH5U5SE3zpnT7I9yKZn+8D
	 8/pzzTkU2bXBLxoHbbdElBcejF20j64yAowkQFwM+atrIelHnZ/pvN9Vr/g1OboJXIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859648;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nOHfZ20S7JojkTNWQ5NEBSDFGfkP0DfmyfWWXHrTums=;
	b=xgvlelVS3nJcqbGIdP8xPeWnP4quyzs3b/RW5xPkCuEw53XDhrYyMgb2iHLP1lqKQUA3
	 7ulDEupKMFNJkZbYfytw/Yxv3TE8csnO3QVwvTr6lymhEydX+8By0/iiYp0xh0klVD8aA
	 VmjQllQrHHWRhAKk0v1D1eLRMh8XLPU0zwsbUx2RUllEzG6lnoRKNa9H7M18pHplBSl91
	 /iITCwU8aiTRO3ZfedETdLuHtFdwRwbK9dQx8aezaK178aIZcBixesnjaJ5/+qux5w0fX
	 O6qpJTXJ92ZZLTLiw8lnMYTO6cxALdYSlY7Egrlc5zLxRBvSH2mNuu3GXspbNVKv26Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5966C1F000DA;
	Mon, 21 Dec 2026 13:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859648;
	bh=nOHfZ20S7JojkTNWQ5NEBSDFGfkP0DfmyfWWXHrTums=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SV874mye6WCVe0J0K7aZL1smVZHMXEL8G8uR/+4qMgxP7orG4d0DjUJtHet7CS8S7
	 6tfyd+urBT9vrrMuuAmWrhkVYaLKVbMk3yuNWF80iSWpDg6usILrDW9dZzJ5AjC7+F
	 MirUfmF1COQOdA1uw6E/Y/slX5OvYEREQE9Nzx7AkORIUlu86J8FsOpV6soFbu1ykr
	 tFsovZhFl/5m9Ldv8fDO3V7g7MG+dw2nnOu3J3eNi3un2YgbGe9j5AvcWaMDbv/ore
	 64ROU73pREM79hiue7Pqbtntupzh/pNXuZm5EfSc1Cb9ZwNUiwV/ChFOjOGEcHmVA/
	 ctajCSthubtmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE3855626E;
	Mon, 21 Dec 2026 13:27:27 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] ASoC: Add Maxim MAX98505 speaker amplifier support
Date: Mon, 21 Dec 2026 13:27:26 +0000
Message-Id: <20261221-asoc-max98505-v4-0-3acdd3927c97@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32PQW7DIBBFr2KxLhUewOCseo8qiwGGhKqOW3CsR
 JHvXux0EUVql1+a9/6fGyuUExW2a24s05xKGk81qJeG+SOeDsRTqJmBgK4FEBzL6PmAl95qoXk
 n+9iRExRcZJX5yhTTZfO97++5nN0H+WmV/F5k+j7Xoul+xhwW4n4chjTtGuHBeUPGRIuqNurQB
 ZQGhbI1RTIhKEeg2Go/pjKN+bqNn9tN9sfOueWCW49aShl9L/HtMGD6fK21m2mGf2moNKq2zrF
 ex14+0/KRbp9pudJQfyAwLsTwSC/L8gMJC590hAEAAA==
X-Change-ID: 20261220-asoc-max98505-639f6eb0edbf
To: lgirdwood@gmail.com, krzk+dt@kernel.org, broonie@kernel.org, 
 robh@kernel.org, conor+dt@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859646; l=2064;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Om/dUVfbyvfyZ1EhQGInBsJwZr/AcGHe7MY+/uZNfw8=;
 b=N9maatSpG2O9IXQ0+Tjw+yjUXkwYXaJBeb6B5U2EVC7CFYRdoNdbSMj9z4YXQT47Zc4cd11Qp
 /e5FuKwhv9LC+NhuyPWzCeoJw4ZMJF6bh4ihswYGb/CpJGyS/yYnTsc
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Add an I2S playback driver for the MAX98505 with a DAPM-controlled
mono output and speaker gain control. The codec consumes the serial
clocks. Its reference can be BCLK or an external MCLK.

Changes in v4
- Keep MCLK until the output has been muted and powered down.
- Quiesce the amplifier for sleep and restore the requested path and
  gain on resume, including after a failed I2C transfer.
- Drop a redundant include and collect the binding review tag.
- Link to v3: https://lore.kernel.org/r/20261221-asoc-max98505-v3-0-a27a0e27bdfd@gmail.com

Changes in v3
- Enable supplies before the first I2C access.
- Manage the optional MCLK over the stream lifetime and select the
  source together with its dividers, independently of set_fmt().
- Cache configuration across system sleep and mute on shutdown.
- Link to v2: https://lore.kernel.org/r/20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com

Changes in v2
- Describe the supplies, optional MCLK and interrupt.
- Validate the signed volume before conversion and accept clock release.
- Separate DAPM locking from power-up rollback and name the I2C ID field.
- Link to v1: https://lore.kernel.org/r/20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (2):
      ASoC: dt-bindings: maxim,max98505: Describe the speaker amplifier
      ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

 .../devicetree/bindings/sound/maxim,max98505.yaml  |  67 ++
 sound/soc/codecs/Kconfig                           |  12 +
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/max98505.c                        | 722 +++++++++++++++++++++
 4 files changed, 803 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-asoc-max98505-639f6eb0edbf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


