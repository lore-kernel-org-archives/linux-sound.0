Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835933;
	b=0Mu37uTsyvF/tt4qMuvmQhVlvck3oJRh8WglIwpnYE4DOCNRixvGk0FPO92b+f+d0aAA
	 SuEZSZMAIrl4xFVI9+nw/h+Fq9N4l/UOh/JK1LHny5GKroO5q3ZKCYWFIYgF6LT17YT1o
	 pFE/c4S5gVqpJEhDNwtAhlJh4RYzqTcGHnEhAzbyDYOUA5+rkHY1YYhzGuTFHi6L2Zfqn
	 bvuomL/OFkir8LFWDQDIfMJ2W1yUtOcwAmM6n4ALkQlT1J22IuFf1nc7U1afxjkheiCxu
	 pVhFjU1UHl2W5KUjCFhAZgo5QFr6LACzy1+mKokWxshhDG+eyUAg8JwyaDSnJ/4x06Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
	b=eboIlb0rWt+gCykQ1yUh7lnysoUA7GKai0/UVRKkrAi9RZGWYNJXvvS3w0Ti1vOqp2Lk
	 id360UrKgc9QDn3JYk9entnES6u1wJHg0n6I2y+1Kj9VlgzuAHs9KSLX1mHpDyABp+cl0
	 yPLyaxDdAhmbRkTOp0AGxA3rxHaIszKAltclaZTUrDXN/rr6OilMg2SiBKGBq+ff1Lrkr
	 Wt7/Q4eXWPqpW/Ed9JKckBL3i+hRno2XzlC5VjRoLW9HU8lfIM9q1LvAxFo12Xkfb7VlE
	 cvpCCJCwD1xAJWaA/H2tr80M5RdVX0gObAI/NZiUWJP9T6JB+26R2+YSB84t8TDu/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR7jL8sk;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D3C606A682
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 17:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D3C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR7jL8sk
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so876373f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 09:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835932; x=1797440732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
        b=OR7jL8skO9ngZDYyzksmhIYVqR5q98jrg4eJzTnF6PEWNj0bvOTWS5Ard/364EzkfW
         4MwNzwspxMfg4Pn79Cnm+6sJK6hETji63FDv/tPLhXaQ+65FOjO6D/cLGIJaV2DOZtrN
         VWz3g/Ok/cOdCRWzpQp3HuoEiCW90fX0BInB1x9d6ISggK5nwQ4nE6gOCfhUyvji+8W0
         E2hfEwXnG6WiXVgTYjDBPJ9HtULwvBUdD9maDEEA1g5QrmVkATpalGti4/aIySK1uXME
         cV2AFBwVuvwXqtSOw6gEsAcw+n9jUF38wdloVFDD08MXO+mpGI32xEujPZwkSEjzM3zu
         +O+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835932; x=1797440732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
        b=Daj7SKhn5+Tft9ptKj4fx4wHNEvCnguFYks7YnQx4BeYN1/YQ+J9bdw13Zk1f6C+XX
         WHPTU3gBVwN7NrR/6xnq9zaoX6sTFc1x/jAWw0gGet2CFNlLz/wqT8PBpwcSsnsgbfAT
         TsHr1zbHtd2Ek/TisMbP9cIOLpcKO7S4WTNKc3xd/X3gdxJ3RplOv0r5cRICl310wHY4
         8Va0s0L1ouyEulQUWex+AmKcDho8xHBDWWr4KQqa4r6tBN9croWetmhwag0bo46XxoZV
         /O5KL6s9a0mtFazzIBCuTK4/SeI5CosZIuf+x9keP3b6TH1WcFz+7BqpYWO+GRoifgm/
         DOVA==
X-Gm-Message-State: AB4q+uEtvI3EkZRR08Q1DUDMW4P+WsGUIyXYfkY2w7h3TH8hXDjr8Tzl
	CMnIJxaETTUcGCoc8kvzxvEdOBwk+bFZGsmELWSzyAuCuyGIoZ939oGb
X-Gm-Gg: AZFdTZd3l4KhpfMIinVaVnyqb3KoGFUZJqQ9ZcqnBROxt8kq7NI3O+9XJ6kH6t/BNnE
	/H80/AN7SUIp6r0GcZ/glJ9jSDcR8quoj2Ov2ncm3cSbJ4WACWX5/RwjE5+rsSk4x4Joo0Qbc5A
	yY59E7EGzvpk0sFDW17saNIoG5aFXxRbIubJYjZ8pRcqxY8yhhZlfa5HOcs8ytcY2rbVlBWYP29
	aeVQPs0/viwZiQoU4u2C48CpvqORmxQEoKUo1k1AKnEJdc7VT4b71S5yCnzRDIqJ/z1F/tQ3Gjj
	6KBOJ5qRQePi8v+tvTiqq6NoFEVstyLi4Qe7q8a2s8ff4C/KgeNzwTtA4OK0CPufu4108lXi4zx
	fRl/W0QE2shNftYaIhP5LZd2G9aObILUejf/HTdwRdVUKgVGDkg+LQfRW7traKYRpRAaNxy0F/C
	shBkjqxMSGOyiVe1Pq5yhmzBrUXMf/RoeFVaAgdgf+Pmw6d4mM65C3Cbxu1m/2ntJm4c+PWQgBc
	7TaOs37mxDvNBRw+Wsj7LE4XomDGWlKCPXVLjrY50GV1D29YF7hjBGxV3dA27S1NjzPv60awUgD
	GRb6/CoJnYZ1ltYTIdkYeGb80kiav8SpOGbAeEdtpBrkIK3LAvD+mk8wJkH9PEdNOQZvo3/F/te
	epwKPU9Ax2CUAX2XFwX6OaP4IeHwIUV9lvMWZQRmMi82OQwDZbReTzqR8YlKP
X-Received: by 2002:a05:6000:2b93:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4e03fd8e801mr5217447f8f.7.1796835931554;
        Wed, 09 Dec 2026 09:05:31 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:31 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Date: Wed, 09 Dec 2026 18:05:26 +0100
Subject: [PATCH 2/2] MAINTAINERS: update my email address for touch-overlay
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
Message-Id: <20261209-update_email-v1-2-129a4db93ee9@gmail.com>
References: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
In-Reply-To: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=651;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=bJlKhuHruRcQyBlA9b2/tnnamseQ18FNhcVTihry24I=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrvDPWX9f/8zoZGuuuZL4qHgW18R90Vzxqwy+2N1a8
 kubw7ioo5SFQYyLQVZMkaX+rtSDyGPnnn7zOboQZg4rE8gQBi5OAZiIKivDP8OeW4bzJ6XPv6NZ
 fb558U13zkcZR+KXJb7Ney43adtuBwVGhivOHlPDDS03/5XJuG38c646g2PHtKYPt1caPKi74vc
 3kBMA
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The original email address does not exist anymore, but I still
maintain the code.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..ee361c370283 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28385,7 +28385,7 @@ S:	Maintained
 F:	drivers/platform/x86/toshiba-wmi.c
 
 TOUCH OVERLAY
-M:	Javier Carrasco <javier.carrasco@wolfvision.net>
+M:	Javier Carrasco <javier.carrasco.cruz@gmail.com>
 L:	linux-input@vger.kernel.org
 S:	Maintained
 F:	drivers/input/touch-overlay.c

-- 
2.53.0

