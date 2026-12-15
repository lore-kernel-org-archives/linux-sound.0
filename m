Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378801;
	b=CaxnOQr5mVuCrO188ICMZ52ya3YIXzPC7PcDIwUamo+4yHDjobSqfOHx33FnO0t8RjWL
	 AdtYtWPf+30LVKiz9ClJvlWPSoeTQS6wlKL1fSP8qbcpEtxTTL/a2f9EZLdA+P85auBxa
	 hmXuKRxgtyj5OY2iDACiHKrLRYYGJF6BSPR4kusmh6SdzaqubKS7SPEqcbUJQ49dbbGRa
	 bJkczfocU9qnN4R/EgwKBmiL0T7ar7KwAEQcUMXrvkf0jhmeDDDr3fuNmceBck0WnmPil
	 tMOo13PY7K/OfzpDRzkUP8407lx5Cds6G0eeVE9ZOqsnhB0zYXI+QBopaNneiOk0bKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378801;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kj02kIuMcXFo4P/auYX8IWtyrTlhSaD/EPBudselZeg=;
	b=UGnEMErg+F4mkB/RS+Z9VQy6ZYGS6UHrcPWGWDSID1TQ8cgkqW/sSKV872KB6XSKdln5
	 kXcVb18NEKr80lL1NJJRPCMNgIsd31mc58AF3VmmrHTld4I9hcerPi9O5xLNPzweej9JW
	 WD2sJeGBZy4TE9zXd+XmeuSOoSZ868gsIRRIBP0urEUKdMQNob/V/svEd7u72n7Pn5Jk9
	 Pxn6DVWMHGEQ6/KJOlWDpEFRrHCdHvD+6WFNVcSdO21Xpy1LRG5Tyl3RC84Wb8FBkcVRi
	 dfykPu6/zrDJ8rQj85eGZrWiVR4JLCwu8l/T5jkW+R8z/0QtwXwZI4ciBHakxiaR3lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbYu3Na0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F33606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbYu3Na0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797378801;
	b=3DleNNzuhuUQ40fC2d8EmGMF235EHPammtPXPdXLm1vsjI+5O4EMFI4/fRdWYZyS9sTn
	 D9Rm4dwHdTp04Yph+KETXHWvIrafcBX4jQFw6bcQYHyv76DqMXj7jiHcGBLEWjjgM/iCi
	 pXJBGgdsJ/Dms1dSWtptDrR1Ly9YOYedMWwxDLnHUNNGQy/ewAMX9b/HUQg3V76maExAK
	 Gobmmmsn04S6zQnE8/1l7R473gkriAD9T6cttDitA8tXIV33juvUg5RumoftvAr/HO6xu
	 wUWRpdJwgi2kk4Mhx8X80PIg7QxiWt/1A3WQIbqwoWWTa4JLC9gWjOOvpgGymxr8vCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797378801;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kj02kIuMcXFo4P/auYX8IWtyrTlhSaD/EPBudselZeg=;
	b=UBxqXdNvLot+cBrZDmDlNBo4ibnXESswNZ/o0cumfAJHf1MKChRG6+Vbog2D3smJA7O3
	 lJW4jSV5UKQNbkcnMt8QXmJcrybwFTsw/B+XEIpzV3QzoVFiJ0G9aIa438a/5iXEgEACv
	 7Z05YBOz0Awz59fk3mtt125pNdfqWFmR8pGfaxY/8wYEGouj/VxmvKa5R4c3tgO1vI2Pa
	 Jdp8LSNJay/L6UmyUqV9y7Vipi8fXraOKtwS95Cc6dE82sT9inFG+vqi1k6fErjj1OAQY
	 O56t2m41xu0mAbopq2Brw2CnDTAqf8FejeBFanUTDBgH66dQMOSHf4AlSkWjvJzG9ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 699471F00936;
	Tue, 15 Dec 2026 23:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378800;
	bh=kj02kIuMcXFo4P/auYX8IWtyrTlhSaD/EPBudselZeg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SbYu3Na0FjkCynh49CBwQwtd4pQCM4H+BpZdVhGM3oY67PA/iZ235qK0/jSKpJ5vK
	 svvKdQ6NyvOUQnGMCxYg7vKN8O3bNnFNemc/cQ0wog6I0OTDD6gx3YDsSZvhhJNiwL
	 vktto4pQPU6pUBQ0Ud639Is7DTRw+NmUPY7+iZ7LctiSuUGhWnlhwxnns4wdcecH1I
	 163l8dWI9giF+QSGo1WSW/dR9oUeMFYqytuJLsZKtMjhjx71QXBzPRfHofD7xstrk+
	 EAeeNZfJAAL/i+XZVle5kjzZQMtQ3q2iWyE//F5dWz+OzPLP3DxpJnJnsGh03GsL16
	 B1H62RclipKuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0C36543CA;
	Tue, 15 Dec 2026 23:53:19 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH 0/3] ASoC: rt5682s, rt5682, rt5668: Fix the I2S1 data
 length for 8-bit
Date: Tue, 15 Dec 2026 17:53:19 -0600
Message-Id: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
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
X-B4-Tracking: v=1; b=H4sIAO/SIWsC/yXMQQ5AMBBA0avIrDVpJwiuIhZtDQZBWkQi7q5Yv
 sX/F3hyTB7K6AJHB3te5gAVR2B7PXckuAkGlJgpVKkYzd6JCVMpRatNXjSYFDrTEILVUcvnN6v
 q3343A9ntPcB9PylB+eduAAAA
X-Change-ID: 20261215-kbug-l2500-fab89d249a6a
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Oder Chiou <oder_chiou@realtek.com>, 
 Derek Fang <derek.fang@realtek.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797378799; l=1200;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=KHMn6uMDDj5RaJh4SbeIAe0kvgZ1QAO7YqyuxWlWm+M=;
 b=QWydueZ7CqUq4u+s4dKa2MYJUMyhZ8dv0xZZfbt/HKiJ+G3VWbga08+a/5IJfe1ynytZol7M9
 2QWiXJ7dSn7AxzCjkn/N2F32TFvabH9i/qQmE+VAP1+dY6HI+a1Owqx
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu

The hw_params() callbacks of rt5682s, rt5682 and rt5668 set the I2S1
data length field for 8-bit samples with the I2S2 constant, which has a
different encoding. An S8 stream on AIF1 is then configured as 16-bit
(rt5682s) or 32-bit (rt5682, rt5668). One patch per driver.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  sound/soc/codecs/rt5668.o sound/soc/codecs/rt5682.o
  sound/soc/codecs/rt5682s.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.

---
Weidong Wang (3):
      ASoC: rt5682s: Use the I2S1 data length value for 8-bit on AIF1
      ASoC: rt5682: Use the I2S1 data length value for 8-bit on AIF1
      ASoC: rt5668: Use the I2S1 data length value for 8-bit on AIF1

 sound/soc/codecs/rt5668.c  | 2 +-
 sound/soc/codecs/rt5682.c  | 2 +-
 sound/soc/codecs/rt5682s.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)
---
base-commit: be5c4810e92e3a5e68109f9a45a13cc9d5d3e284
change-id: 20261215-kbug-l2500-fab89d249a6a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


