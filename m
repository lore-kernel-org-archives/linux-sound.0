Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425963;
	b=4+3HEzkiWKf57+KD/4bLdj8tDENSbkVKZSldKWXY18TlXCULp3vVxMwVT5ZElDpNF/sl
	 wdYVOGgkQ+oAyzJWTqEqg0wHA5FV8XZ279ThonzwKkdXHyFtpi344dAxtZow5T0DJz202
	 QRGeokse/v9DRk7mzFETrQnYqrpv4eHmG1d0j3SZnKaHDHpgJKB/uEDbGaltNgreN0/8i
	 TmayGdcCEgy9Aa6ocdwlgJx/I5fYe9PbuUBtpivux/g6l8JcnE3ZOSUFe9tjpDFBKTbwo
	 DCVlCjSzhU1SHTKWV2s8LVjpvYJ8eCEZZ3gCcTUKH+r/NsF3ZJivGsq+14OvWO9OYZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425963;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=cdVxI7syFHk0Bpp/hANjlGq/xnVvkiFs6vldF+4As3U=;
	b=3WKQamEPCINQ/b0GCrW1MLfgAO55Fogbtdo3IB4RzQFL+luun3+X0UTMg9FqSPBBn7tK
	 1QQBgcWUzl7y+p/jaH+Qw2QZPO0R6DjU1aU/LM4FQANM54Zp4F461xxmFl85+DMMM7Mu0
	 im4nGO2I3t7zfF6mJAUfPJMdH8rNIQS8m3NnQs/rRx5o3WeMsKZpm91J1x/4IHfzEHzVM
	 TspGPb+Jvw96l57bsyEXOiZg94iW6H5T0fzm7ri/4oj7Zov0vs7OQchyci+uFBKlWcTCg
	 6vWQQO+ZdhF68xZiOwkLuLeMqrPjqppwZpXrRbXrsH8a7yq/dfwaFQvZcU7ozYpQoDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xiedada.net;
	spf=pass smtp.mailfrom=xiedada.net;
	dkim=pass header.d=xiedada.net header.i=@xiedada.net header.a=rsa-sha256 header.s=default header.b=e1dpkl3L;
	arc=none smtp.remote-ip=101.71.155.68
Received: from mail-m15568.qiye.163.com (mail-m15568.qiye.163.com [101.71.155.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47942606A68B;
	Mon, 28 Dec 2026 02:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47942606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xiedada.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiedada.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiedada.net header.i=@xiedada.net header.a=rsa-sha256 header.s=default header.b=e1dpkl3L
Received: from [10.64.198.176] (unknown [IPV6:2408:8459:a20:4df5:80eb:5588:7611:f2eb])
	by smtp.qiye.163.com (Hmail) with ESMTP id 726740be1;
	Mon, 28 Dec 2026 10:45:46 +0800 (GMT+08:00)
From: Xie Youtian <xiedada@xiedada.net>
To: tiwai@suse.com
Cc: perex@perex.cz, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 christophm30@gmail.com, qbarabanov@gmail.com
Subject: [PATCH v5 0/1] ALSA: hda/conexant: Fix speaker and headphone routing
 on Huawei MateBook 16s
Date: Mon, 28 Dec 2026 10:45:33 +0800
Message-Id: <20261228104533.54009-0-xiedada@xiedada.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-HM-Tid: 0aa2ba8a28070a37kunm0eb25ec1141fc4
X-HM-MType: 4
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOSEhLS043V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ0hLGFZJGR4ZS04eHx
	9JGhlWHQkeHlUCFhMWGhIXJBQOD1lXWRgSC1lBWUlPS0NBQ09OQkEaSUtBTx8dTkFDSx4ZQU5OQ0
	NBTE1KSkEdSR4ZWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=e1dpkl3LvD0CVtKj9cJ/8Lp9on2EflKx++rAKzTOuZlHCJV1NnrQtw7VwiFQpZsCJcPWbBSbQOQn3ZiffdIhF67vkzRX2WmCFyKhOjNeVVNLS1lathOmoJUEKyhRMZGIWd6VFLoIXNPN2JP7WY4mxg5E44TxUdWWsqMC4fZNfXg=; c=relaxed/relaxed; s=default; d=xiedada.net; v=1;
	bh=cdVxI7syFHk0Bpp/hANjlGq/xnVvkiFs6vldF+4As3U=;
	h=date:mime-version:subject:message-id:from;

Hi Takashi,

My v4 from October described the same pin wiring on this machine.
Your reply asked for pin-config hints for the generic parser instead of
changing the routing through a state machine.  This v5 follows that
direction.  It sets the canonical pin config and keeps only the minimum
hardware selection in the automute hooks.  The delayed rechecks,
control wrappers and routing state machine from v4 are gone.

Christoph's v2 solves the same machine and I learned from it.  I am
new to the kernel community.  I would value a word from an experienced
hand on whether this direction is worth pursuing before Takashi decides
between the two patches.

I tested the patch on the CREFG-XX with the SN6140 codec and codec SSID
19e5:3291 under SOF.  Tests covered PipeWire, bare ALSA, hotplug during
playback and suspend/resume.  I did not test snd_hda_intel because this
platform selects SOF.


Xie Youtian (1):
  ALSA: hda/conexant: Fix speaker and headphone routing on Huawei
    MateBook 16s

 sound/hda/codecs/conexant.c | 56 +++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

-- 
2.56.1

