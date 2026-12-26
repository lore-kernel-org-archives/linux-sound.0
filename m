Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285748;
	b=xUJK9y9OLjaC5bQ2Abauxo6hpXD3SZBOs8kxTBP/q4SKaMalLU9Cg7aSpGNQXTZfad1b
	 FzrDhpplcu3miYcP3Uw3gVQ5ggB1TlqP99T8W0E4hiUsVywrE0SXP1L+4QSuNitZ0BNlj
	 sSHuIL0dudScVXHEEzBlkIaxQav6tssz/8pcf7kT8fgvtsbX2md2OHpde2qgYVqI/FqPi
	 R31yl8raeAhz9orcHlWfPcCeBbCmsg4R/pkDeDGbUpsSSg3PJUgDVu6/GnUasyyfXUGW1
	 fWIDdFQiqcn5RemVbrduaRxA7C/Mvvw7ZmP6u0mt8dYqEF0cnm4TiKv1OOlqn7+DuAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285748;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EaoTwFU/fxYxZhvDLnnKvyLlsGd2yy2CLQaD11AuM4g=;
	b=a4oEmWih+DW1lI1NZhy7crAlWVOscXlwj7+xZeVTsFL80qs71yH51L2p2loiYwbBL3JZ
	 7JN3gpfoCIgFdVtUdiYKFcmTr1mjhWyGD55McUpIbJtgFWQH8tJBlQ5bMTArphwLt15nB
	 7AC8hpOayChN5a9yHmNB8Fc+xdg5AuTFwADZKEae8+m9AYgEtGpGnuigDQLoARXoM5sAI
	 8Acr87iXCHjJFxmBXiEToZwRBCLMXweZ/SXc6BqKal8UsZPrLEYtfL7ru69xgkNgotaFr
	 hbViOsZN15yaJ8T1FkcmbUPYBYYLM5w5uPSUb/dzrUsimOFgnaPY5vbK+7Y3QEdnc7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3dAKKhG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFD0606A31A;
	Sat, 26 Dec 2026 11:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3dAKKhG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285748;
	b=ymeO3z9LV8ZwavrDFZZimTaka1ZwB4yy2yNbwhVtbhIwQShXYU6DFawl0l/am10D8Pus
	 m1h1Cd48uo6L4FTHkLBZWI5uEBw72IvMuQolE9SiLjde08o7EiTd8Vr5eiBHNQDSVVnr4
	 0tKCPge9eNMfwaj+EfUYFUAj7eTVyU5PHWk4CJHtyO0TVvUHeeFDXXVEUYqNmI9tw4D3y
	 S+pWT0pzJkVNd4/sbbi6wKlb79EdhBovniCtWX3QrNqnfkUvocYdbc7GPVV4AkvHSnGTg
	 nOExsuckOeLIePFyVEwD+RXUvCcGPnKtRs9KOd8D3IKu52F79G0+Da6LFfYq4goLNJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285748;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EaoTwFU/fxYxZhvDLnnKvyLlsGd2yy2CLQaD11AuM4g=;
	b=f3rcEYBzrds680zIFTws9Hc/8dfpEL8EgMnZ1lRZYcLeHWCsLSRZPdIKT1Fh+7BEsNZW
	 99HkOEEA43epYMisbxDdaAPFCktqXQe1kJFb63Y5XMn5LL8WVdBMuhQxkhFDJbcN+J39w
	 ZEP+rZRckiEco5hEnouGS9JP2RYIEmX6KziavdVOK8sk3w8V7TxbeGtq/kf3/IBaWO9J+
	 gXS+xJH5oY6FKlAKDKopr9G0VDORZCqLKL1JCTEZEHP25p90nW3h8BBYzeht//hnvHm5S
	 pD6MxMq54Ad/fSz5jwmJCDY47ZLBy8QiF+8xNKS9YWA8vDYa5BPEQt8hfOd0H7jqqlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2D621F000D9;
	Sat, 26 Dec 2026 11:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285748;
	bh=EaoTwFU/fxYxZhvDLnnKvyLlsGd2yy2CLQaD11AuM4g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=R3dAKKhGDLZUN9PYevH3n+w1S/ArJrYHO+JgkuL3ulLzARI3MxoRcrU2iln6kYrcJ
	 y7bb95D+ODpOD8SE99+5BQGJtmaTawMNHDOcDJ6vCcBYCNdnSI3PfG2S7WSfI2909F
	 EWaThHvJ+L1eeC5Wo8nRGBHqWgzuNlO7GnGt9fZigh4Mv3SowgaRgwLgg8aKxOxnkC
	 9YZactqqWh+kWW/tIo6SW0rUMVi4Gv7QOREjlUGV5F2LxjlIT6WX11fBlxdts0FBS4
	 NGrRUS7jliFdA4y/0SNj4etY0Frq9lA594ThdcFL2NiTHnOyPcldFsDXlP7Xr1OjtG
	 AAh7e6Yi9sVIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F9CA57C46;
	Sat, 26 Dec 2026 11:49:07 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v5 0/2] ASoC: Add Maxim MAX98505 speaker amplifier support
Date: Sat, 26 Dec 2026 11:49:05 +0000
Message-Id: <20261226-asoc-max98505-v5-0-d1981aeb8303@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Py27CMBBFfyXyuq4cP+KYVf8DsRiPx+CqITQOE
 RXKv9cJXaBIZXmlOefeubNMQ6LMdtWdDTSlnPpzCeatYniC85F4CiUzKWRTSyk45B55BzfXGmF
 4o1xsyAsKPrLCXAaK6bb69odHzlf/STgukr+Lgb6vpWh8nDEPmTj2XZfGXSVQerRkbWxBl0YTm
 gDKgtBtSZFsCNqT1Gyxn1Ie++FnHT/Vq+yfnVPNBW8RjFIqolPwcewgfb2X2tU0yZe0LDTousx
 p0USntrR6pustrRZalh9IWh9i2NL6Ja0LrQBDUE5adPaZnuf5FwbhvATCAQAA
X-Change-ID: 20261220-asoc-max98505-639f6eb0edbf
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org, 
 broonie@kernel.org, lgirdwood@gmail.com
Cc: perex@perex.cz, devicetree@vger.kernel.org, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285745; l=2923;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=FpMTiEGkCZvESfpsZPgTLvMT4Dq/2rJhft0VchhdIa0=;
 b=YpaHRRr/DXKQXTE2dGWpd3q/SBza7XNQDvdqKny2fJUrTnB3iNTVwZc1NkNZxZR/bhNWAysg6
 VQHvdSw9AfIBVBCerS3hdFKrAP7hLUk7iy/+qjdeNj/Uorz1hL3zrDP
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Add an I2S playback driver for the MAX98505 with a DAPM-controlled
mono output and speaker gain control. The codec consumes the serial
clocks. Its reference can be BCLK or an external MCLK.

Changes in v5
- Use regmap_write_bits() and mark cache dirty on failed DAI/probe writes.
- In BCLK slave mode, stop programming the MCLK MDLL/M/N dividers (matching
  max98926); keep MDLL/M/N programming for MCLK mode (matching max98925).
- Reject MCLK selection when probe found no MCLK, and manage MCLK across
  active BCLK/MCLK clock switches.
- Guard amp_disable() when already inactive, keep active/hw_dirty state on
  quiesce failures, and unregister the ASoC component before latching
  shutdown and running devm teardown.
- Guard live speaker volume writes in max98505_spk_vol_put() with
  dapm_on && active && !hw_dirty so deferred volume changes apply on the
  next power-up or sync.
- Keep clk_id and missing-MCLK checks effective when set_sysclk() is
  called with freq == 0.
- Serialize DAI callbacks and component probe with the codec mutex.
- Link to v4: https://lore.kernel.org/r/20261221-asoc-max98505-v4-0-3acdd3927c97@gmail.com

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

Sashiko flagged issues in v2 and v4. This revision has not been tested on
hardware.

---
Jiang Tianyou (2):
      ASoC: dt-bindings: maxim,max98505: Describe the speaker amplifier
      ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

 .../devicetree/bindings/sound/maxim,max98505.yaml  |  67 ++
 sound/soc/codecs/Kconfig                           |  12 +
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/max98505.c                        | 884 +++++++++++++++++++++
 4 files changed, 965 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-asoc-max98505-639f6eb0edbf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


