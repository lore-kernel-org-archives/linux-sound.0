Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796869408;
	b=KtfgaOdAUrgegFY8BcX6SjJU/XSt97DnsXN9t6pDPHlGC1BEFUM+6SFrx3w2skF07z56
	 wJdFtRvwTbrFmdorl9LEUbOH0ZtKoK1eWJes5Xbk4NwS/Obq/rMqkB9yV7fG+GF6O1qRL
	 jC4U63CZmrp6nZmWrJo+ibCEZ8IaCe1WwxlmZUdf7EX2f0LivWcMlZpVIE9VTqFvqvxFA
	 TQg53yL3I3QwcxtoFzkAXFLW1c4JU/z+fyFJky/jy+iStME+lv6jdyB+dnff6ul5shWom
	 Vih2/yCC4kN4x/qF0pKhk49MhkUo8hMyh/LtYi2dbHiPol61M77zCS8JtRuMGo8qxdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869408;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DEYcp8Y34iXIMR6SFYGfqV2asCEm1W81Boy5SIJuzvo=;
	b=QEgdANMLu5yrzfKGPmfRlkUOKSwS+MeK9xSTLRBbSrl56krmkD9ZuTKK4lj2TcigfUYP
	 5CxqfVPIcp6u9zi28/SqLYF2gOXoe25mJZf6Rdja956C2IkHAbFWKnqJfUA6kxNjGGUVw
	 KLhmRhrd0zwy7Q6AEFFBegodObe3XrVWLIgTCDPg8FCTaABalI8VkoQrxplV3aoUc1Pbj
	 9dcnbLYBuvjHn1Ubr7F0P5NQA3SbnWS3WkWxRQ7sbpohn9klUiQJSShRxNcnAlFmhX3KF
	 PeHQvaHO7b7R80YwG7QX8xv92bj/j6yJ1Fxyv06/Xhe6sD6j/pvQfQ3hoE4oBefrnvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0iccFj7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F332606A31A;
	Thu, 10 Dec 2026 02:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0iccFj7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796869407;
	b=Cu044f9Y8PkLGTBGRb+3y04oaSMJWN4sc1OK4zm+BAcDQm2AfKgq+HSEbD7fgwRXhFWu
	 L3W1YNk3hshQ3qqWE5Z5BPjfaIAVURENSqyxFINh/uYyzbIuc0v23hv/mMRwotkdSBfd2
	 WOUOqQ/36ez9GAb37GvFPjOjKx+mvZklP+I8mFdicHwuRVbvUQ2hiCZ+mFiIV0oAjxr1F
	 lzoAc6khWMkcNazkc5RwSm3oxYRZy/ThpcJFycvpfgXUGpyYkLlTKq2QYbMvagK5/19ng
	 Nk/+NTaiY/8U1ocKhKonPOsrOP15HYJOPcN67v7GaFnVGcavwEjrvH7vNtKP0tYMUCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796869407;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DEYcp8Y34iXIMR6SFYGfqV2asCEm1W81Boy5SIJuzvo=;
	b=laCj7TlV6ecW4wsRluxbzcVY34qL7i+DCBU82RyCuUOi6jt0ev9icTr9J3pn8vdTuo6W
	 rpQSCdRX/1LYJdH/6pTSnjHKiyFC/cnyqmwun0RRUQPAceXmKHI3oC3jCnvxGYkdQ8+3H
	 tybxULN6NLM6/OJa498P/lJbOSIpVpoHru+OOaOfxzEn9tKjypO04U++nKI/NkTC04nZk
	 Gzg27H5hqXlbMTIR/1qvwJhP43I9ymdlWb4k0Ane9+79rZqyoXjg9SHgGni6ecIdMtak9
	 N9WOgIO3wNY/7ADFtvfXzsZdLsCSe1XCJdPpX8zZ+EU1VRBcC/+ZurMSLQdd8Tyyopg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51B2A1F0092B;
	Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869407;
	bh=DEYcp8Y34iXIMR6SFYGfqV2asCEm1W81Boy5SIJuzvo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=b0iccFj7dolKimeIkU8cXE9emer0jGND63TWBI2cMQY4Apgjy8Yq0pXpL3IABW6IL
	 Ti/9Fnxie7/2s3H9AsNb4OdC+tK+AlbdKkvm+KzqBQ4KyVY96Sm2NBIQ18Zf0X19Ir
	 Ol/4q/D3i+5KKDzyDcgP3G5p8cBeY2ppAwMd71P+cDEkDsBIqoTMc45Y0evhvkeavm
	 wbzr/hT94SuczIPO1umU3qzpar3yXBIlUDEf7dM+5pauGfm92lcJWfhXkVBb6L6rBp
	 ZjSdvPvDngn//bgt9Zrwg4lm00BlqfTbhFVubLUKMO27s5N7RGILZt/GSEtGqOJv0F
	 TlckL9hnSoxUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7EE251D15;
	Thu, 10 Dec 2026 02:23:26 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/2] ASoC: Convert CS35L35 binding to DT schema and fix
 Class H OF parsing
Date: Thu, 10 Dec 2026 03:23:24 +0100
Message-Id: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJ6aT+cBXDoi0jjoFCOmA0h
 Ltbdfkt3ttAOQsrNNUGmZ+iMqWC+lBBvPvUM0pXDNbYY23NBaOSG8jh248DBkmdpF7xZJzjSGd
 DgaC0c+abvH7fa/u3ruHBcfnOYN8/BFOtxnkAAAA=
X-Change-ID: 20261209-cs35l35-yaml-bindings-7055ec3803b3
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796869405; l=1538;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=FnFeNgNqFLjjJz5pwcThGUNIgBY7c7kmTK7mckZQw5w=;
 b=5fXtRDZ84wszoRX4GxR6rjglzpvw/1YKXni/BrVMeLZDif15gu/c5agAowglQGnC4ZlLvgRoL
 ByR4huNNaD/B7DFsfQE5iZ8ee4XAewT3EOcc1JLDxdEC1Z4PdQGNqVr
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series converts the Cirrus Logic CS35L35 devicetree binding
from txt to DT schema, and fixes two OF-parsing bugs in the driver
found while converting:

1. The new cirrus,cs35l35.yaml binding documents all properties
   read by cs35l35.c, with ranges derived from the register masks
   in cs35l35.h. It fixes the cirrus,bst-pdn-fet-on typo from the
   old txt binding (the driver reads cirrus,boost-pdn-fet-on),
   the cirrus,classh-headroom-millivolt example typo (the driver
   reads cirrus,classh-headroom), and the 3-byte cirrus,imon
   example (the driver reads 4 bytes). It also adds
   #sound-dai-cells.

2. cs35l35_handle_of_data() read cirrus,classh-bst-overide from
   the parent node instead of the cirrus,classh-internal-algo
   child node, and read cirrus,classh-bst-max-limit twice.
   Fix the node lookup and remove the duplicate read.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (2):
      ASoC: dt-bindings: cirrus,cs35l35: Convert to dtschema
      ASoC: cs35l35: Fix classh-bst-overide node lookup and duplicate read

 .../devicetree/bindings/sound/cirrus,cs35l35.yaml  | 320 +++++++++++++++++++++
 .../devicetree/bindings/sound/cs35l35.txt          | 181 ------------
 sound/soc/codecs/cs35l35.c                         |  10 +-
 3 files changed, 321 insertions(+), 190 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-cs35l35-yaml-bindings-7055ec3803b3

Best regards,
--  
Devon Openheim <devopenm@proton.me>


