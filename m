Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069792;
	b=uKyCDAghx+pa39Suyhhots8g7g5JpFAH/RiwHGhVoNCij7ki7WeMbbYN0ZnF76kvFZRO
	 WBD5ZbzimqqomnmSmD/b5D85mYJpUUc4LHA5viR2RL5Bd3mYqUE2Ql7YKKhfQtw8uXpT5
	 R5kfjnUnHdxllkp2eSvSu+ZlYQH8vYYpaf6gyS4aQAPFoyfYIUR1ZQS9voq7xQ0q4XTeR
	 pFzJ2K3Jc2/XBhvWpNogwtedIvd7i8dNcrc28d6GGcRlUFKVWg1DfjS81ZfozwZpLlFJw
	 FBKPtvZwsC6lKdun7+Ie9bJwZ0/nYO7gwwGLd1gmYnXTAvc6BC1YK2cOi64ElvAeYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
	b=vDWjh11CfvTxwBwi058WCOL1eNZEuQJnivW8dIVuKK9ep9Z9xZp+2kYLnVVRV6acpVan
	 xHrug3j8QYs2xCyUHBKNT5gz4ofuQD1mwBOMtqOu71pQkbAwliPWppElqZxZvh0lh8oIK
	 anm90Dnhk/3R8j13baXu4+t5cheVgRClK8aTguXhcGoHsT/hc5DJlYv/FL09h32EUbhe3
	 KwkOkMamIApkh0TAVcmNofEWfvLls8a6y8tbe+9FhLRpQK+gzlAgUiwqorXpgOW0Y+78b
	 H9wJjg4exa4IISPtBFn2fSnxa/SvNZhuLDJq4XBm5/2ePIPsRqPfhbRO+8jGEuoqkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs;
	arc=none smtp.remote-ip=74.125.82.193
Received: from mail-dy1-f193.google.com (mail-dy1-f193.google.com [74.125.82.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF2C606A329
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF2C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs
Received: by mail-dy1-f193.google.com with SMTP id 5a478bee46e88-387609bc451so1363768eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069790; x=1797674590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=t86tdxVsUDjf3rMxe4p5UISHW6DyDQ0mFv8x6CuNKAXoKK83Jp0g3lGFcSZwihb2kP
         H9nZx3gqzkG5N6i3M1C/QVXvIFdxicU3zp2sLcavpuMYO5h5RXST4EHWTwgk/MW7SLov
         hgldU+51ZHWU/4DZgG+wSgCgqyXkEWel7GAfKEPxdlzpMH9BxV413h+wuYQjwTLYxFt0
         0t6OpdXBsOjjEBOfK5d84vc12PbqeZviU60SAyXzxaPsETiL3i9aj0tFLvlz44NMbWCn
         KfxxqEGF0FOVcJnguLcPJQ4N1CeGQNZSFnZaDgFQcAfu+4dBlD0UIeAZLR+bKVQEw9zI
         8D/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069790; x=1797674590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=qfqxJUjlnHPzm2ZCICbTCQyOGGOHrH2MkV1m2uqgTF+wMwExnd9PdH0mMgPUNC9sj6
         btD9Hsbpw2E8wiC0+wt2MyPjNYxBaGci8YE1rq/BO/8yGYhOwrQAvzJ/plL8AB62+mTJ
         9XoyUeojTlTX1S05603WnQZHgp9tp1gxD5sm2ZkPCjkenMb1HPV3GypSTN00AbwVvGBd
         FAmaCiHl7dLBErhzr/2Ew8HxB/O0R2Flu/4GJhpcEn4F6SmNRoh2Ekc4DFF8kWFXWTap
         Z5wO81WaTyRdtSQomJ8MpsWSQLSvdcNJzVRQ4MKE2XJcqrVeIqz/9uROHO8KzCzyYj64
         qQow==
X-Forwarded-Encrypted: i=1; AL+hErGPr1SN7guKLc3RVf/chGoZF4b8ZIW7ul+sYuEq7FTgaLScoEVq/dy6dHxGiQUZN8zRc2Kd9Z8a5iy2aQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9znY76rXmf8Fm5anOpzOOCMtoOr8uymVPcU5++ixsXvWSyDTCF
	E5YpYG8FpX/9FF0llOzAfN2jVmNGB15F74Y+V1fXQLiOCjvkB/yDfbuz
X-Gm-Gg: AZFdTZfFIhlt3r4PydEN8FMdePGWgIeKTSuc9IF2SVW/JHq+K921aZek/4xF/QRt/NP
	CXjEA0S/qNW0CE3CNEazCiMc9ulDeIcZ1I0HTuzcbBIYX1ZJK1pCRSgd5K20Nk6wigDlJ2hFQ6F
	kY18Y8okvK7tJULsz81fJG1CHPrW5o9BOwLesvsE5Sg7oO0+EM4vcSL10hgKVvBquCaS12yIvAt
	oNxuNwOG57IXz0VE4rGXI+7Cgla7PDc6Pl+QlO7j/6P5KwNi/2wyJpQzRuidO3+Op5F2mPpxOcv
	Q2tWCT2V4PjXt1sbVRKka1sLk6XgcedXm/ixa8As9Pu+8QgLed48ZiqcAbti754pQFxmpA8vVy7
	XA+DflO8ioo9asmvos8534Jc63csgxKend04PUxKnGWx80d3Lqsfdn9COVL48Vkjpi+m+S6ETva
	tBirVUuSIwsRpqnn1G1oT+Te9tZ7FpGrPdB9xt8q1bn0MyqOwq/4yc9PVWsodPv1tTcF0IYwj1v
	MxoAsm2iLA1KDcO/KlMw6F+h2/mffrN30MxpPFzWAHCldXGCYXlMdZyGmBZZAnHVf/VoRpSRvNg
	3eZq5dWjHTBl1cVQwMLHaNGZk7WMHQhXKZek/VQAwG9rjV7JE40Acpk7JA50wjzrKM8ijeH8ycV
	Ap7mWsbQI6ujL9IzTjaVribEe6psVtOINOm659CN2f+maLh0O5yVo5GH0jdnChxJGhmUAEzxm4N
	cfzqaMWZ+QRUlBZMnOf0k=
X-Received: by 2002:a05:701b:42c9:10b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b621130870mr1194710c88.12.1797069790241;
        Sat, 12 Dec 2026 02:03:10 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:09 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 01/30] ALSA: ad1889: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:06 -0800
Message-ID: <20261212100235.42454-2-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the ad1889 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/ad1889.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/ad1889.c b/sound/pci/ad1889.c
index 42a8fa3f4fdc..6a68eca01f3f 100644
--- a/sound/pci/ad1889.c
+++ b/sound/pci/ad1889.c
@@ -16,7 +16,6 @@
  *	Better AC97 support (VSR...)?
  *	PM support
  *	MIDI support
- *	Game Port support
  *	SG DMA support (this will need *a lot* of work)
  */
 
-- 
2.43.0

