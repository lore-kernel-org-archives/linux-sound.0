Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531290;
	b=eaTwFmFPG0aKEbOp42pNCqMkuGdZLskxEt3hhH67rVoaBrgA/0TQbKgSHVXOFyXvZ1g3
	 fhCyYEuD5rQV5y0Xgk5vOyp86XuXFtOuSMagBOWcM0expc5T9JetzQZ9EixmaXnD+FAFv
	 89rinz+dZrgud/br9SMOrecDxFXTR4IwFwiPtChFvWFGKrZC8oH91UN8q04/VPyPW+1E+
	 7Wqdd7hMALjh0yMlbxSVKCiTD1nToaQOX+ooovJabc7t7EsnePs5S867gKIFi91mb4E2Q
	 gtaAvHouM76IvfBGZ/a2zZmKoQuXTECC+4IkH2+84C6oRgy6Vsw9pz2/r5KxiluxAlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531290;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y7fmldEkXlT8rkXmLCDeS6RDMt2Vquuj5E5/6xsex1Y=;
	b=p66DoJqgSSaQREPClIv/G1kAfVlhETStKpWiZegLh+i73acXn0KX05Kwj4G4J3GV151d
	 eUK85xX3C3l1KV25fRI4tLcYaCM+93SvzGG8XOIxHMjN3Po7y25ZNeFw03VhVQ7wh0S/j
	 NMzJ9QBiCTOYk7TPz9YQj0SS0qTzPZc6gCs6WYdA3ovmqTsV+mQDefesPuHpnQUm9KXTf
	 5JS7LdSF1Uub/BLheHktODmUSRVCkLNzvLFE7I41vFmU+8CdRwKRTNOzPu86byonLu064
	 6UTysKbEciCqDE+XyP6pjuac+ywRv3/zTFOkO7+N64ZJytHJJMSBBP8tgfij1EuHHMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2LPyPjR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE88606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 18:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2LPyPjR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531290;
	b=FsyyIy4S/jUnKt1braWatUTr5AzSJzJ57ths/UPJWG7abSvzXge4UGF8hcoO5L2tbA4r
	 hVBptapCCeLg/ktidvxfNbmEARUWJDOso1+HnHBUwQepTax9qBDtEJz7GvEDvmb3pY1S3
	 wvazmhKr+78cdMSmWZ9WzUyiwWAVGBDQzZbP+6Fg7DnmvzzQvJCwV44LDzsqFkYuFnOQm
	 9oK03BnF4Beu71uC+WpK62L9v07tSHjCsPajZI8r/P0apxwawl+Mh6CYFLr5ED+Xc/YBo
	 peb/7383ngB2dRhd4o5aF0VemehXMJ7OH2VDOEspQV+a0G7aJqtIlGrj836CGMWZ7MQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531290;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y7fmldEkXlT8rkXmLCDeS6RDMt2Vquuj5E5/6xsex1Y=;
	b=XAHp4joSAZ7Uu73awR5Ii7ZbYjeWd/mgLtBqQWdWygVhCLDct28cDnR3xbvebnFBgaig
	 FrgeOCaqBxb7u3SAetkT9viA1Y2OxCQtb30vhV7/7Is0ACgFRXSHSmjbSD04UC4t0Q2Ya
	 Na7toQenFNWAv9QUCJCE1i17O/UJm1fkZX1vHly2EhF6/60FUxjvb2d8zmpOetlyuB+B0
	 AOsVQmreinX560aeIusXZw9Ev1q5kMZBKNvkXgF7h3vYfJubPGeQZYGjL+DOXicPPZYgU
	 VQ4AgsfAkXrIsE94yLRC1SV86zEmtQ+CzmcnqWAw88IrY0b7kNYK81JRnehUqG5w45Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7E3B1F000DD;
	Thu, 17 Dec 2026 18:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531290;
	bh=Y7fmldEkXlT8rkXmLCDeS6RDMt2Vquuj5E5/6xsex1Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=S2LPyPjRnlaCYU5BDkJy7iFvnKu4WmtFmWA053VHX0iGidgg92iD1XEf5GvJiD2ix
	 8ngpjy7dz++I4nV+jgmB0AalvOEGfiVBc4ycwoOHLqt4lCgLRY4b2DviUuL716vTwy
	 k2OYmmCGW4Ba5dpcQlILXWhJzAD/aGoABwPA5lVX61xoU9ukIpnk4QDbS1rL+z4qst
	 tzC9tzGITAeOahrF91nJKiBcDUU+GaNdHClgtK9v8GhWA8y8mZr4H29/eJuwy9O7VS
	 0cQ+s58wCida1uNxN0OWrEfFKDIwAnS/iWGhnK7Xr4eXYVQ4vBBB51D4lEji3KdV8P
	 z1gAZQAOULJbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 489E5411A7;
	Thu, 17 Dec 2026 18:14:49 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 03:14:49 +0900
Subject: [PATCH] ASoC: simple-card: Remove additional devices on driver
 unbind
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
Message-Id: <20261218-simple-card-aux-remove-v1-1-64bcbe7e0e66@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDQAxA4atI1g04I0ylVyldTDOxRvwjqSKId
 3dql9/ivR2MVdjgUeygvIrJNGa4WwHUxvHDKCkbfOmD865Gk2HuGSlqwrhsqDxMK2MTqhAS1dX
 dEeR4Vm5ku8bP19+2vDum7+8Gx3ECeflqfnoAAAA=
X-Change-ID: 20261218-simple-card-aux-remove-f6366dc8371c
To: Mark Brown <broonie@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable+noautosel@kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797531288; l=2050;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=Eb7WJP/kmEzpn3+0tAeGEhKgCO66ayLUzrx5megj4Ko=;
 b=yyGn94wBeKtNR46CMg4hQXcgRE6aasN6LG8RpePGkijYr0ab45MuJb9Jli61UT+rTpFSuOnTK
 jIhwGTOb/NNCYVGv5ykTToQAZnQZ9gogUftOuZvyjhTyXnZrrbdWRcB
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

The additional devices are created from the additional-devs subnode,
with the card as their parent. of_platform_depopulate() only removes the
children if the parent's own node is marked as a populated bus. Here the
subnode is marked instead, so the call does nothing and the devices stay
registered after the card driver is unbound.

Remove the children directly.

Do not backport this without commit 42d99857d6f0 ("ASoC: core: Move all
users to deferrable card binding"). Before it, the card probe can return
-EPROBE_DEFER after it has created the devices, and would then remove
and create them again on every retry.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested in User Mode Linux with the
audio-iio-aux driver and an emulated I/O channel: its device is now
removed on unbind and created again on bind. Not tested on hardware.

Fixes: 6d8ad35d119c ("ASoC: simple-card: Handle additional devices")
Cc: stable+noautosel@kernel.org # needs commit 42d99857d6f0
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 sound/soc/generic/simple-card.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/soc/generic/simple-card.c b/sound/soc/generic/simple-card.c
index a033ab6e2..abfe24667 100644
--- a/sound/soc/generic/simple-card.c
+++ b/sound/soc/generic/simple-card.c
@@ -496,7 +496,12 @@ static void simple_depopulate_aux(void *data)
 {
 	struct simple_util_priv *priv = data;
 
-	of_platform_depopulate(simple_priv_to_dev(priv));
+	/*
+	 * The devices were created from the additional-devs subnode, so
+	 * of_platform_depopulate() would not find them.
+	 */
+	device_for_each_child_reverse(simple_priv_to_dev(priv), NULL,
+				      of_platform_device_destroy);
 }
 
 static int simple_populate_aux(struct simple_util_priv *priv)

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-simple-card-aux-remove-f6366dc8371c

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


