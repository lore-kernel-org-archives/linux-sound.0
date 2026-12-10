Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796869410;
	b=GRT+3U3kLDnFrF6RRsh6yo/mUrZU+46auM7BBd2h/PUiRxTLnJJmOUm2rI4ht0PNODhq
	 T/E8fFg22iG+RKUACT61JWtyvNfMa9HCgosgmwhz4AqqAnKVF4sUimHFebpX0P2TK8eXa
	 7fEiW/DpFzmIc62uErwgLS8EYl0gTetJmv5xqfd3vavay74rdBjOz+xx8GwObEet+8LMn
	 2MC2vrH//wTYJzhZSWpiYHSCOgHUkujQrF8ju/94AWLTIEqbxlaGIfx3GObZoT4cmR6/r
	 3XjXrgjZW9NDLg1a7kZ/t/1oj1frSAvn3Am/vH7ydOz0BgB1DbKDmBHDCnzT73b4N7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uBasQJXxrkCZMEY1B5DO1MIloJFy1EtqxZpQvcVn0ik=;
	b=yR4urTdKYBmL7cVC5/zw0AZd5e9ghTmsSfe0GPWXYzr6uaaxNJUBwTtHeyW7E5IQfkhn
	 4dLq2FtZ4mfGMpU7EacyyCGNL6aTJpOGOdk/oVMtBuAL6X0iETb112NgRoOll2JlXDA0n
	 krXEM1EIYGI0a0LVpRDZkyaOd1519lYJtB4/+NcdRYiYKDvpeL7bgaysWGph42ZxlS7lH
	 hH+3rSOWHMHJcvTLedT/n7bBnF2T8yB5Yju+R1mhG0VlnHc95gITGKV6RsT5qOZdX3Gbv
	 Z8YVK/lFJu4i4fsR9i2dHNJq+YkSQrwE/bD3rMjXyHuDqLgeOznWX1/Jf76SI7RTGZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BWkT/Bx8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC98606A32D;
	Thu, 10 Dec 2026 02:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWkT/Bx8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796869409;
	b=HB0ZURLlYoGK3kUMpqmkjkFtUe2dnWDseOWK54LJhjmgtDkJaZVSA7jj89WRImqiVh/y
	 4fiphFgzqg1NcPjDRd+GdxB3bAx8FdbfTgeI+yPJArskRSOB+4hIEBj1SeHRKdhBbD9Ih
	 lyYrdL9U2TYrv6a3BUF4if9JZPs5D9e1b781znLndfIMRUZabv/42TLv0b03tL9/XdEt9
	 eDqCScDXF+zOdHSKMoF14o9rvRs6Qqpjb/wG4ii403Jojd8Fui0nl9+l/F4IwEXkMgXCP
	 LjutH+7LjsZZcUWighWsPkutS3qOc3AuO9J78PsJ7N494r9KmFPvi7GEnyWPuz4o49Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796869409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uBasQJXxrkCZMEY1B5DO1MIloJFy1EtqxZpQvcVn0ik=;
	b=QBl/j4dlyxQJJlSm2zqtZ7UNJfAiP+Aqc29tDpuzG9HQmmdHxQUOSIYfhLCc+eJj8m0n
	 /UAkMHURNKhrlJNUUx7LNQapzIs5O78lZgTJQzEW/aMDARY87cUX1AunftH4OtoiZjb+q
	 HN9Nwjspgjy8oq/qJ6ne8n7QbCIMc2rDV2J8mnNQoKTEHjfUezNPlXEoc1IfNDpmGiIgR
	 YyiRPFlV+3ITWdZfO5dBJ35sQ7C2DCJtfwEQ1Bn0bTSdWVA6qe676SuWCrGZzQ6DqlSvk
	 /HOGTtohviTKF1fv6Wqp6hR2R6vvPw8Ngp6y3S0gz2uq5V2i0gHPNj5Ti5eNXTKd9Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 850311F00A07;
	Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869409;
	bh=uBasQJXxrkCZMEY1B5DO1MIloJFy1EtqxZpQvcVn0ik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BWkT/Bx8usFUIYvzk4nbWs8Dh9/8GobzNeKhZg/MZr174CciC2EAfDUgLbE+H02Zv
	 ULuyBt9JYkzcLAw1kZTof9j6RLhQa0HMgKXJip9zWeG55nJip/adVWw8eRbn7H9voI
	 sG26IQdTE5JEb0Aqf0fhlu/pgFyhmGjZ8m7wgRx2DhNNEeyUTmkpjeRsaAuF0YEbGA
	 q0JT3P4YxIAwvp7/iWihLeWhnCo87/1kfn9oBk965Cqnmi9fNWdVxMAOp8J7wT2JWF
	 SldpgTEN232IrqrdMUILdQC6iU+C6U8FckFmysRMZ8DBRSJJp/gu014HX6G058fW/h
	 +2/Zhg24U6mFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1569351D1B;
	Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:23:26 +0100
Subject: [PATCH 2/2] ASoC: cs35l35: Fix classh-bst-overide node lookup and
 duplicate read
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
Message-Id: <20261210-cs35l35-yaml-bindings-v1-2-cbfa4f687c12@proton.me>
References: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
In-Reply-To: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796869405; l=1496;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=f3LxowWdNHxqVIQXUpIefA+c+rVxsRKMOxaWDH2nrAg=;
 b=hkKp7eS8VsvydxpmYNGF3Pzdm0vjiZlb+HugSlYkN0VBoIZO/POrkczYaxTqqX7Je0oFehEN7
 Z46yVBvXE02DCwybg/H2VKnUqTt719tuzCpQifTfVXAMQTFZjZld/H4
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

cs35l35_handle_of_data() reads cirrus,classh-bst-overide from
the parent device node (np) instead of the
cirrus,classh-internal-algo child node (classh) where the
binding documents it and where all other Class H properties
are read from. As a result the property is never found in
normal device trees. Read it from classh instead.

Also remove the duplicate back-to-back read of
cirrus,classh-bst-max-limit, which read and assigned the
same property twice in a row.

Fixes: 6387f866a2cc ("ASoC: Add support for Cirrus Logic CS35L35 Amplifier")
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 sound/soc/codecs/cs35l35.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/sound/soc/codecs/cs35l35.c b/sound/soc/codecs/cs35l35.c
index 33b6bca40..00e15437b 100644
--- a/sound/soc/codecs/cs35l35.c
+++ b/sound/soc/codecs/cs35l35.c
@@ -1318,15 +1318,7 @@ static int cs35l35_handle_of_data(struct i2c_client *i2c_client,
 
 	if (classh_config->classh_algo_enable) {
 		classh_config->classh_bst_override =
-			of_property_read_bool(np, "cirrus,classh-bst-overide");
-
-		ret = of_property_read_u32(classh,
-					   "cirrus,classh-bst-max-limit",
-					   &val32);
-		if (ret >= 0) {
-			val32 |= CS35L35_VALID_PDATA;
-			classh_config->classh_bst_max_limit = val32;
-		}
+			of_property_read_bool(classh, "cirrus,classh-bst-overide");
 
 		ret = of_property_read_u32(classh,
 					   "cirrus,classh-bst-max-limit",

-- 
2.56.1


