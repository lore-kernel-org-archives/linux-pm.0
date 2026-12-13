Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797141102;
	b=VDu/qam6lWmwAnFxluPeR2+Znsk1reADvYJrV7RJzKnBFL27Osch+KpEStb7jDvD+Kzb
	 R/7tAisXMcCmcUbeWCxkpr3qFIisSfotQPk42KEPhradN1uQk/cYsXzz6hz41I4moXgV3
	 80sM+dVwnRHe46Mx7yzYwP8wX9WtQ2eOnUcRbRtVHgZotsmI0i8nGsWU/SbYHuAotS0si
	 Ae0Rvbf3ORHVbED2T94vHmlNr+DskSjGKreVhJfAngQ2e5JlNFgOmYkNq8g6/Md8chKUs
	 s6JsdcaQNzL9FrPP6S0rMnCTvCb2WVYCqoTB2ZqMZwmK6dZCUAnmKArqSukrRxpMpiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141102;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=rHdGbNqTH2h2SMtfxvuqeZ54p0OxCmx8zMIz2bj6SvA=;
	b=Kd5u44tyyHI7y7dvPrqhHKg0cRaMMhl5HycxEKSl1J6Qe+tavqorwevsoKCiCvUbL6Z6
	 rmgeb8spQxPBRzaytOqkavEkIjBHtmrGAGLIJ3Jzr+jxQay94XvsE8sgp25p0697sDyXD
	 RZonCbeuuxQwU/xc65lCXwV/tHJyG7MPumRcz6bE0oAAofDPhq1iR3VbGXZdu6rxHi+gS
	 NuOdNZfUkx3DIWop9mBACmd0ZHE1U8S+WTXBH3hijJz9N7tILlihC7TGgYCcknKESqT9v
	 +ls0bR3wcryVLWSlYLR/54wcYl+Sjrd74756faQM1Ij14BZNKMScdVuWhUK2G1yNGKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=TPHbNQ6H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6CA606A327;
	Sun, 13 Dec 2026 05:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=TPHbNQ6H
ARC-Seal: i=1; a=rsa-sha256; t=1797141088; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Yajv4+WthMKrmw17UVj2YuGtoqIYp85EpftPbg56qHlwrejuUUpr9cuhzRAjDCdM+XT5ukQC0u66MxPdP0V+JfUiKuvTqITfT2hczaQOai2BmP0eITdLLVs3EIPBmDY1fCigNaK3kI/sg9jgkX5Tn5LhcgyZlGQRk5WB9HJ9JKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797141088; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rHdGbNqTH2h2SMtfxvuqeZ54p0OxCmx8zMIz2bj6SvA=; 
	b=kbVVnjsWQySjZbsbQeyoSVfzoB8Uacm+BjG0n6fj9GuUvQjgUH93Qxi4Rur34O+xnCgBPhSjom7+TtybyRCKE7/HY4m73Qsot/A3fhi94dOPwNKHuUtw4XIKMWqQVNpXJhZrKmV8ighAIoF5nMaNFDa4ffse1BhoWx/DXnkC580=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=TPHbNQ6HzT/G1V9Cy1QkMobNpTKGiibYLQ9OD/3++6BiD7VHEQaqPyx4PIhBbSqStD2bQqIxkr/nK4exLe6lVNXOEVI/eoD5nnchOkWdIRMVqEcr77sKsKR4HmeB5PeRAyCKlT1qbw9qsXIlynawPEQJwHY3FYJKl9yGzFdZYV4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=rHdGbNqTH2h2SMtfxvuqeZ54p0OxCmx8zMIz2bj6SvA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797141085675700.5663189275591;
	Sat, 12 Dec 2026 21:51:25 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id C685BDBA308; Sun, 13 Dec 2026 02:40:15 +0100 (CET)
Date: Sun, 13 Dec 2026 02:40:15 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>, Joonhoe Kim <26rote@gmail.com>, Zhendong Liu <yzddmr6@gmail.com>, 
	Jameson Thies <jthies@google.com>, Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger
 changes to wake up the system
Message-ID: <ax31mmrJkgbiZXJL@saturn>
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-8-tvlad744@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="upcqv3wuobqdld2l"
Content-Disposition: inline
In-Reply-To: <20261211161608.1773-8-tvlad744@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.121.42
X-ZohoMailClient: External


--upcqv3wuobqdld2l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger
 changes to wake up the system
MIME-Version: 1.0

Hi,

On Fri, Dec 11, 2026 at 06:16:08PM +0200, Vladyslav Tymoshchuk wrote:
> Do not do this for the SC8280XP and X1E80100 variants, as their
> firmware sends no notification when a charger changes.

Is that verified/confirmed or just an assumption?

Greetings,

-- Sebastian

--upcqv3wuobqdld2l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsd93sACgkQ2O7X88g7
+pqJgw//bbn5fUOj8UY105Bs6MOtcM9zaSqSAUOErK10/27mdxdX5EqPKwjEYDS1
1UY527fdlV/Gpv0t/NF1uLEgRH5q/i/OyMqpZvc/5xDgFxo7uCk1xOuIIWbpbh5c
omobH13uZkw7HPGaGwOY9/LG4XeJXpK47nEcBnh/MS8Xoh7vLAsMPJOZJjU0/Y4d
0ivwd8yI6fvds/h0hoCICXjmdLUMNpnrguC6QvNGvjhepA4a16XIQL+iF5Ckjo0r
8nQihmMxYAkR/P82j1nYIp7HYt8Qf0WO6X51GAFHoCi4VN+zStAhg5ZP2jlp6QaR
g5jlpfNiGFAEfyntrCt1A8xR+fUPq814cCoh0P2hAm0/+E85uBbBo1nyq3ARfbvH
8Ayif/Ys/CtCDlt5JRPHtVIqBHsmfy/SLX86xZ3s6xakb51zJHP0dpd8gBSosSZ/
ZNIgjOO0KQkIatCuHbhvL9qdgCETSIIx/nFojKNuZlzJnkuaXqdI6NlMG1pAZT/H
vrL5wU8EhAcDjIMr0naQ+//23qCZzUpODEAkFR3d9WLBVzgnek8v61l0qAxBAXtQ
ADCbzzffrp2d9j+e+FqOymzmYYaaT5xZ0z83YvGSgHHJdiZDEQBEUAuRFuYYBtkC
g6kY9gi/Z1/mJmPvww4RyDmzNdgA/yeV1LPhe8ZHsoNvEss94Ys=
=cZAd
-----END PGP SIGNATURE-----

--upcqv3wuobqdld2l--
