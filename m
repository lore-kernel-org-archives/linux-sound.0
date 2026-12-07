Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635639;
	b=YXdEhQfO2WUzk9fpzo+4oFUiil5KkuhkcP150vEV24ZbQJqdrlcP7GoImSQp8hOOMxhp
	 ZSdM8KlHcOiucCJEoUpY0XBu3OJATlik9I6qz2BhELN21Ds3udS8eCUILxEUQ4tnfUVPJ
	 6oqaDnOhDdaPrvIUzd6mcTGgqQ1Hp2i3hJ6MJ1r4J2NPR1bVkFI/wxnsQdnb+ekz8FUFg
	 79ZkpAaj6/YcY/bRIHKzQ+BDR6NxueQeIdadbNLdG/DX1jpKvyiaGkU8NMRmsAbt1t5w2
	 gIG+RKjf9OnRB40hlFvd7kfCEINDoIfRgOmnyCU4v2gdq+a037L5p2wvvR1jMRbFxSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635639;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FffDd/xiojYckTmXWb3Hz/d6HhAkM8Ro+sZrCxYohow=;
	b=2jrnv9PvxOYZy/ATter/d8HKcCqrINEbyJu7X/cDPK5UNtw800Ta+aIfYQjJs3q00b4B
	 lcife3U5972QKOR03dG88EoanBhtbBwFxngB4JF+Q1XOF4GbDjUAYLpVLJs7CfI4VyFUI
	 WvwtDVFy/BqeH5kHIV5g5r9AqRlsIPv2hlF6YNFM0rSuN1nleChazDgv6ttPwG+2uPJ6/
	 6kdrAdmW/8LIZ6uqN0MnOgZINseHf4wLnEXXMFa7pD0JaaziK6pOJrQ8ae2ttFuROdhmf
	 zla+NG5N21WQ+0yiKppyyjxw8GF/rCbEhcJF85s4eSCAyVByLHJ53mxdDE54lOufkgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doN9mme1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104D8606A680
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doN9mme1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635638;
	b=hkhS7/Bg6IZVDrGflPvyS2sDmSpxgDiYL6jV8x/pOJx8QIfms5tfmbtn1qqldARl2QPx
	 FGu6jBbJIWp6P/6C2KZjR+fxFnAn89hIHL8YkDZ027Z5GwgIATls5yDnahVbnyELP7x5Q
	 SJV4zfsK76CKVpsww+Tczoh496SsgcWIGi7WM9VF2g125CjdT6TuQyOu83mo5BqSkzwjI
	 DZHm5PSUhJmVai7HdXlhuVfcmiakeJRFlKP6wC/AjX5UcEc+6C5/ojWrv16I9kXYp8lu9
	 LwFD1ERQL97fObIRtbiikh5aUj1J661R0kOFhiGa6ElRIlO5EhhxYEqkVx8z5eP5zTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635638;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FffDd/xiojYckTmXWb3Hz/d6HhAkM8Ro+sZrCxYohow=;
	b=zuHHLHmqiYctfuRnvs81sJuVdpo6CjO76gog+8idbNjDlPBgcinFQtTV7EspU0FsMeYx
	 KjKJQx5NTDbgMqN3Y9W9De1+gEbtrbUWseWY0BlSjF4e5oN49JvoY0CIg1wLiLrtsbKn8
	 ApeHnSN0yw9cYA8ZKw/lX11pCC6X3kl5V4m9W9T9GAJesYgudjpj0eIIyK6RtFdRSk66g
	 HJxETz+vTCcyMX3Wm899pFmlfG7Ry0Fw0JSJU5dFHll3fDKjoneXXjdPSfNb57UvYY+0f
	 2a6AnqQQcudE8PsxSn3JJ/YKa/yy7KOamh+bVxVbrLzlDMw5B38OAIicoM64YZCWKiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A265C1F00A1A;
	Mon,  7 Dec 2026 09:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635638;
	bh=FffDd/xiojYckTmXWb3Hz/d6HhAkM8Ro+sZrCxYohow=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=doN9mme1bz/hX2mm/vWShwZ3sdSt8GNTcqMRIeIszumH65DNXIRSIIaAH7y4ak+4/
	 vxXLJLiIWd/A4Q7/lLzPuy9RiTmJbyczTPJTWxucXNfxobIDE+ZCJlCZ+0P/aZOquj
	 irn7DvQyOp039fBsIRRT5/5atZlU1io8N1stxS/TTxge87GHvuuxGNR2wop79UPcf3
	 Pblt8E5BwBdIjRLDeY80h8+3gdHvR+DhO6g1/tGJaVb2HllvU+tUJ9MbKjVvAJnqg7
	 WlScd+T8Zocpeo3E2Ij3w563vyBYdcdSpSv5zcQ1ZFP9BZjTDZwG6+O/cSwMyXK2E3
	 BFpaeciHW9SRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3214350C04;
	Mon,  7 Dec 2026 09:27:17 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v6 0/3] ALSA: bebob/oxfw: bound AV/C response walks to the
 response length
Date: Mon, 07 Dec 2026 17:27:15 +0800
Message-Id: <20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPR7FmsC/43OPQ7CMAwF4KugzBilv1Am7oEYnMRpgyBBSRtAq
 HcnKQsTYvDwLPvTe7FA3lBg+9WLeYomGGdTaNcrJge0PYFRKbOSl21R8ha08XRPAxglCDdZFaB
 S9basEHVRI0ufN0/aPBb1ePrkMIkzyTFT+UJgIBAerRzyKmQHtPNg6THmg8GE0fnn0ivWGfpdI
 dbAQXWcuoI43+3o0F/RXDbSXVmuEJs/jCYZHReF3lKDslLfxjzPb/PmnIItAQAA
X-Change-ID: 20261206-firewire-avc-bounds-3d4723aaf14a
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Maoyi Xie <maoyixie.tju@gmail.com>, Jaroslav Kysela <perex@perex.cz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635636; l=2148;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=GVpdh3O+t967nr9Qp9nUJLmOGSLsjUoO4p18v3r5oVg=;
 b=UNPfmLKijW2PLkJNztGL60Pi2j4Gaq8U+eTwOiiLwP50S2Lb0GPAwD0ODImzoUbGd6n8oediM
 WaOl51B8+NbCkI+tErZVLb0lGT+Reqaww7+I4isODZXhVZikd96C1bA
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

The BeBoB and OXFW drivers walk three AV/C responses by counts that the
device puts into the response. None of the walks is checked against the
length of the response. A count that is too large reads past the
response buffer, or later past a stored copy of the format.

Each patch rejects such a response with -EIO. A complete response is
handled as before. The formats in the Griffin FireWave dump at [1] pass
the new check. I found no such dump of a BeBoB device.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

Changes in v6:
- Patch 3 checks for AM824 compound in check_and_parse_format() only.
  snd_oxfw_stream_parse_format() no longer repeats that check.

Patches 1 and 2 are unchanged.

v5: https://lore.kernel.org/all/20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com/
v4: https://lore.kernel.org/all/20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com/
v3: https://lore.kernel.org/all/20261202070452.732525-1-maoyixie.tju@gmail.com/
v2: https://lore.kernel.org/all/20261130104949.2216908-1-maoyixie.tju@gmail.com/
v1: https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/

[1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/

---
Maoyi Xie (3):
      ALSA: bebob: bound the channel position walk to the response length
      ALSA: bebob: bound the stream format entries to the response length
      ALSA: oxfw: bound the stream format entries to the response length

 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 +++--
 sound/firewire/bebob/bebob_stream.c  | 19 +++++++++++++++++--
 sound/firewire/oxfw/oxfw-stream.c    | 33 ++++++++++++++++++++++-----------
 4 files changed, 43 insertions(+), 16 deletions(-)
---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261206-firewire-avc-bounds-3d4723aaf14a

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


