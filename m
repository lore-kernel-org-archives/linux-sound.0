Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893573;
	b=zJ7tuvo9TNMerZHCBl3YWI1n31F3Nq+M4MO1vc5ymHqGUeUNstJmp1PJQwfkSBbL9cq0
	 fNghVKKTJdniGq7pMKIKnsJTTJ6fgGYjSaGUdU/N9QHugyD6cCCHiezZ4/iCb58Ww2xEA
	 s69KiZFoGqG7hxpryw9BxnPiPVAyN4eyA8okjnBio9EMd3wme87Gubs0h9RtLH8CpWQKh
	 WBg0nfxWAiG6Q7qB1k9bWFXuCnGsJ6g4/4SJfd+IEattIdwns+izJRqDKoEBCrT3ebXdB
	 IJl2bu9/M0Tnj4RU1BzjgiOYoC5xgSAZ5t6KrMFyOh12P5FUtsO/DPzSyv2lIOA9bUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893573;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=vE5uJ1/xq3wD6uvTXjpLaXXxa1pAX8glX7WS7ENYBTTrYXx0WL77fba5uXX6sRxZLAqV
	 Nif0LwkjsiGzOUiAkiv/T1qSnzUWug2+9xZM5JSqXIXBgIkno5ajykD7NpN5Ol3uohJT1
	 FMK5cWAGNEhdgjZsV4N+R1X/4AQ61REP6GSgBFOfVqwEQmUp6xrO/RYG6xmvQlDiftFDm
	 Seo5j+UpqANCmlRU6nVHtKseLGuZ3R8Q6WDFf7yHuUwoo4gMsQggxTMqXTZ7NUilt4Tbf
	 4OWIGlFA53NgiJBSwO1gBqNJMETkB65RzkBvwh5+gRAgkjJCjjCJMEYJUap3BECwxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=qOOn7bHG;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=TBkvSBcM;
	arc=none smtp.remote-ip=23.251.234.4
Received: from e234-4.smtp-out.ap-northeast-1.amazonses.com (e234-4.smtp-out.ap-northeast-1.amazonses.com [23.251.234.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF0A606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 09:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=qOOn7bHG;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=TBkvSBcM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893572;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=qOOn7bHGL0ARrZyRaHsKDBHmjNFuPiHac5lK38hTZWsfilCKBX9PG2X79EmAUCro
	PDPdUyK3/jaOMa+fAvlJw5LhZmQdNwUzHq+inKMZ8sSAUYcJxrkwQctipWMA0lOnSZk
	qNLpdsmAw4k9svQGYcZDw9rdOqCA6Q+I9aJ5CUojt1EZMZFvHzTgMTCDZFOkrvSQv8y
	b3bu0t2zHeDjuw6f0gaCTy3XeHRTcy8BJN8X8i+OuGgYDLWHtUoXmWwXPe7LKIyP1UC
	eonoC6jq9TNC6c76XFrIDsHVTriqk6F3DaL4ThC6RNIAjWJlfnvogQfBzI6+NOdyCzI
	R7hDihPKnw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893572;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=TBkvSBcMx3FeQiJcDc4HPzOgOK16i1w9G4+MN03dmRrw/wdLkqA3Pytz2myaNBRU
	EUH47anr8B7qmBt+O5AP543x/zFatc6X5AFcpA0cPI9BCfkrnqCmP/L9nfRmAf9Kjbe
	2rtaPFZT0hukzIgLXHQAJ+UyZquR4EFZ3bHRsu4o=
From: Customer Care <care@chinamailservice.com>
To: linux-sound@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8D?=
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
Message-ID: <010601a25f33fbee-d1d8be28-d47d-4610-aeff-01bc87b025ca-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:06:12 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.4

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8B
