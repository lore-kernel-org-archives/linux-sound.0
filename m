Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810344;
	b=Fmim2xh91CzDPq8JUktA5KH+mU5QquD5ZxXan/S7KTYOkZ7zTatdCEZIZA9qigXcEBJL
	 EmGx0MWRjO9yayPlDoKNqcncKsjIF0QsAP4gJSStCnZi7j9DVN97N++XM887veSE7+tAT
	 Xs+VB996FqiarABg2RA+Y2T0zPLetgyO/zHE5xqbZu3YeFZ/0Gy7DDgI1u7p+pGItMxp4
	 /jZOHKvj0zD2gVLoee6xA7kGbd3wq365E7lITTlFTsv/jG99x4Xykpk0ZA0t4TweBJ/aM
	 CG4tVe2IMCFeqx8B7b4ODL1rGRYrBqwp4b9UTBABxViKyGSQ2PvmXgX+F111e5QwIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810344;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=g+m8zirD2ZdnX4QnXOg0NXB5Ct+mHwVSTQGDo9Vps82L4DIlWvxu/CJeNRWgKVMQoHdh
	 9Z9S84vqa2u/EPEiExSbQM8eJpEq6Y4ilYZLIDEBbVdn9KLazEwxYnbChbZbb/ns6ERWD
	 jOFdkzgK03YxGhv4jU+LgpjQYjm5VmCqG5gmXSjGJo7XRV1u6CGkOPskLayNx3OrDD/Yx
	 dgq5iaN8768KsXoANWXRYr7N7pwCnEGgcOogdGpyNlUPG59/7dyBRZWYrPICDlpf9Vu1x
	 HAjupfaqkfj3KySdYUNH/GVYM/xkUkGM8YvxfG5hCTxoaYRwHA46P31/I+TzonVrY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=e4hBP2+t;
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAC0606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 09:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=e4hBP2+t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810343;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=e4hBP2+tUqWabkj9ZRFp8PdCljzTOJtasYo2Dy+/c0roEkcxifBmXJ4H84llPOcX
	z/ZnhRj5XfXmmF5MYfHrP2Bb1xrYJNgULiDpYc4ShazXB8BiIH3xdZz/z8WoYxBceor
	euvS+lK/p235UuFlcBCmtPivyQbfZc2T7fOEcmmQ=
From: Customer Billing <support@mslogicmx.net>
To: linux-sound@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8D?=
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3e03a4-44f4ed2d-3a4b-4b95-82f1-5862984becc3-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:59:03 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8C
