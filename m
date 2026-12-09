Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811002;
	b=GEHn5PiJrNjB+/d58XgdGUkx8UK+28k3sRuNJdTvrpRwdHuBguodPaaE9XOEjj8oECiF
	 zjGiaY5prd+dh982U2cVt2j2Pq2EphxKoF9IBt3ocrbxRBS2LhNuTfaTK40WZoaBau6NR
	 n7YGqopUs5dNWAzrVU8wUPP8f+SHdNpmagB2y70fr5wWTF0MQ2vRpdf3K9OMG5gcYI2Zm
	 aw48qKkXocjB/dLPZO6+7THh3tPRPCFMl91jZjF4ww1KFyBbx2Ye3ptwmeBD0F9UDNzD/
	 N3OTASPv1cwX4ypJKR9utMyjDvs7X85a9aG8bCbrFAIJjpJxMGEcr55vzP25XuDLGFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811002;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=oEea1xJTMvQpkJB+Tk+wNl8kLYF4kTw1pDxNv95IUws=;
	b=upPqmUbxB0L/IPg/O/DbHIuMv+2KnDIggKevBUco+RB6bZKK5siy1aebDjUAzkMENALI
	 JTYIMRGrRz4+NSGuB0tJuCLrOLS7k0HzkggY+jsE2JChytHnmsNCNb3W9FOoVoa9PG+si
	 ubf3qYOgXPD/z3NRqH+hbpJbbqlzxRdouDnh3gu0YE/OMzUPYp/dL1oHXmzBPHOgdYOuS
	 LRFQM1BP7EfKNoMIdFWZlNUKphTW0vJDicAA5hMemrPg9hMWlBqdlfxQ6BDJlJcdZZpTV
	 52SNit6V6i0Xca6UJp/N3tobenwGdhX9nrSBNSQWZTwZzxVJG6I9il3xONhPUvL05bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=H5uXHW9m;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C05C606A334
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 10:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C05C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=H5uXHW9m
DKIM2-Signature:  i=1; m=1; t=1796810999;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:X422nEwj4tJQPGCNSmaBXCvw/2gz
   WnfwLFEp8e/FBG7CFZI6+oNne7a0E8UsMBWLtnM+MyyfEVMjidjuFcu2nV2R53c+lspJJJLw+WT
   /EF3vscw59dtwke46PHnEICqRydigjWnSpXwNnkOvgnNWsGRnPDD0I6pzrGuDBHAJJQW+zpjYNm
   XTKmqG/qYYXBrx6+MKaIXC4EaivkfVqtIN0/gAiBxPQJXPkVRxBqjyRaeBshu4aa7YVBKREbIjZ
   7IV4WPRalqOceNHLyw99wvjsDExk+Q9kpAOlV4T+bVB9MYfwJf9BU/1MXdFmKSnmFISu/JZRU9g
   /hOOe1Y1Yf61Ew==;
Message-Instance:  m=1;
 h=sha256:
   RDS7IHWJSExyH3oO+jgb9R5w3GdinfIui4ObGtRMe2Q=:
   xd+T0RzY3/REqXRcpS8Xmv+SMgJuSCUUd852cvBmPuw=,
  sha512:
   qBFcUTl6d2yI+/v9mibdhGz8FjPl5D8LwixHQqHDs664LVWisfc1DeRvEbRQ65FZdwqKWJOhIvdhM1iAP+7nBA==:
   aM6LS0bTjqPcdgE/KaxbZqu9oiDIxz3XX2btC9WHrWswRuN5kBG/FfLJl3GivuomLBcm8UwjoL6jpeW81tjHTw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796810945; x=1797415745; i=markus.elfring@web.de;
	bh=oEea1xJTMvQpkJB+Tk+wNl8kLYF4kTw1pDxNv95IUws=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=H5uXHW9mekaaHAMB/ncsREns8m/G3NJ5PYQcfMJ0aL2pwwZskuzAXp4f5okYmDkY
	 lrDlP6JW5oyE5co3o4X4nNM4o3XfwYePrmQlHLqAkNSwJNsljL80hry24Kvs1N/yU
	 +idWkWUtCc8zqI0ul0Xt9FUtrMQ2Yg0ztY39Mg2R6ClJVqwUOAJUfzU2pvne4v1eY
	 +MGbyUA1jGGRsDq6RTiFf/OTFB4oWkcgxs9Ylq8zXtaYszNBIRWmm16TPn4UtjaBU
	 KiXhBj1/8k1sNsgsMmWOHo/Vscrz4vYWGdjTozejrfpVGsOsuJR6CZPqGCEIO4Bof
	 KM/emozlXQSGkv3FJw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M76XT-1xW1gV3Yi7-00ATCE; Wed, 09
 Dec 2026 11:09:04 +0100
Message-ID: <e4b16967-b59b-46de-8984-b54c00311596@web.de>
Date: Wed, 9 Dec 2026 11:09:00 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB, de-DE
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, Takashi Iwai <tiwai@suse.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Michal Simek <michal.simek@amd.com>
From: Markus Elfring <Markus.Elfring@web.de>
Subject: [PATCH v2] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:PMWNwFBurYaFkC9pYVA/tbYC0qRUJGBPX3V+oYZIVSSVyYtw85g
 QImVrMOm2B/uvwwVRdlwau/lwPeqb86+NxdDPyRxczXqgSRyG5UhoCOtlcPn8PkAJeqtxjU
 /Vu8YyuWM11i5cmNcEAF3pCnYUeAmVidATz6uTr4Of1QFuA/t3+0KQZ+okv3nt0Up5idloK
 4WhjxLfnAD5jtnDhlMYXg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:/yogNG9oaUU=;R7Plo1IQHxMBUy8S1s1G0Hgt6mN
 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

From: Markus Elfring <elfring@users.sourceforge.net>
Date: Wed, 9 Dec 2026 10:00:06 +0100

Use a devm_clk_get_enabled() call once more instead of keeping duplicate
source code.

Delete a clk_disable_unprepare() call on an error handling path
and in the implementation of the function =E2=80=9Crockchip_pdm_remove=E2=
=80=9D.

The source code was transformed by using the Coccinelle software.

Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>
=2D--

V2:
* Heiko St=C3=BCbner requested to respin the change approach. It should be=
 rebased on
  the commit 0b520393790001a1cc82afd2c7e904ec74e46e77 ("ASoC: rockchip:
  rockchip_pdm: Fix unbalanced clk disable in remove") from 2026-12-04.

* The message recipient selection was extended.


 sound/soc/rockchip/rockchip_pdm.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockch=
ip_pdm.c
index cc057b47b4d0..35bc2cb9ef87 100644
=2D-- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -617,14 +617,10 @@ static int rockchip_pdm_probe(struct platform_device=
 *pdev)
 	if (IS_ERR(pdm->clk))
 		return PTR_ERR(pdm->clk);
=20
-	pdm->hclk =3D devm_clk_get(&pdev->dev, "pdm_hclk");
+	pdm->hclk =3D devm_clk_get_enabled(&pdev->dev, "pdm_hclk");
 	if (IS_ERR(pdm->hclk))
 		return PTR_ERR(pdm->hclk);
=20
-	ret =3D clk_prepare_enable(pdm->hclk);
-	if (ret)
-		return ret;
-
 	pm_runtime_enable(&pdev->dev);
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret =3D rockchip_pdm_runtime_resume(&pdev->dev);
@@ -656,9 +652,6 @@ static int rockchip_pdm_probe(struct platform_device *=
pdev)
 		rockchip_pdm_runtime_suspend(&pdev->dev);
 err_pm_disable:
 	pm_runtime_disable(&pdev->dev);
-
-	clk_disable_unprepare(pdm->hclk);
-
 	return ret;
 }
=20
@@ -669,8 +662,6 @@ static void rockchip_pdm_remove(struct platform_device=
 *pdev)
 	pm_runtime_disable(&pdev->dev);
 	if (!pm_runtime_status_suspended(&pdev->dev))
 		rockchip_pdm_runtime_suspend(&pdev->dev);
-
-	clk_disable_unprepare(pdm->hclk);
 }
=20
 static int rockchip_pdm_suspend(struct device *dev)

base-commit: 0b520393790001a1cc82afd2c7e904ec74e46e77
=2D-=20
2.56.1

