Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203505;
	b=wTWO6xFDXVsrERvNd+Il+fUX4qQUQiPJAXWNhMrCNhJpEHQ4vgn0SQti4AiQpu0KijWQ
	 j2TjOBh5f9+ZEQ7mHSs1e3LscYnYSAG/6siLpgL2uVVpELHgBYccZMPHs+wnD/G3uRBcl
	 QGZWNxnMwZXqEfnlzm7qjN88z3ZVAP0jn4t0/eC5I092p5Jf9lBEFun3zOqcFmTRZlQbe
	 DAcT9QIOlM+s53xzRsmZSTyYDDe7v71iIX36QphnS4pfon64lZtOAokBuFCgJgeGsYlIg
	 utzUhp8mm2k8a92EzNiHudqP/Nmu41Yi9rdBGHr5iOGIvYJv25u72WTQj/ln3zrF0nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203505;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HiyUafWQR78G1ho0PlisDRj3QbZiRTwZIYM69YSeo5k=;
	b=mHQCWInda/mSAXwqsi6KsLdXq0qB8Ype3jyF5TXrFOHwHRyku6cQDVJxOQMMe4eU92Uz
	 /eXFfDOaz4tCKVnl54JxPxshfHzqct8A3wLg4maIeJQG2TubBgFbWmCAtkueDHxRaf4nq
	 QXKchQjbDpSFo0uzFmXagqnU7iEg1JdhpSqRUSsJWUSiWSmuMuP1WNwgwAlXmyk+zUJzT
	 aXLdrj0OMM3y8lHyZNK2s97YEUGwVReD4GQT7rH1FG+Jv6gFKVc8Ikf/X0wtqjbNiciXy
	 7diKsU1iLZMxP8Mv9k+/Vgk3bk/wD4jPD1Bl1zE/DT9r4YVW64fVuijUUMaAbjMRgVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MB2I4cBD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6FD606A31A;
	Wed,  2 Dec 2026 09:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MB2I4cBD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7881F0092A;
	Wed,  2 Dec 2026 09:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203504;
	bh=HiyUafWQR78G1ho0PlisDRj3QbZiRTwZIYM69YSeo5k=;
	h=From:Date:Subject:To:Cc;
	b=MB2I4cBDT5kBuQnP6Ec79cknfQJ0RY1OuxQHzhbiyYQ621uVBtQmXjig8smXprNfh
	 x6tq+0XC0zFM8gtl+cGxLj3MdXpinlavSLl1BfHBUz3j4PzeBOfsj8REv1BwtI1lKQ
	 +woRVUG0wW33uwHII77wDGhDFRkaxCsi2JG5w47F3vzQZYRILScLm09B1nDrqASPPk
	 Hi+ofM3mOEOk/Iw1mdjpxbl70WsGiw5xXSQpi2XT9n4irVn/HXkIdMVC/YuS7wtNk8
	 6ixmRAoY6ybbK4ZWNfVt/r88uhkMeimOYl400DHUrKedrMafOwbYzOKweD2tC+7yUc
	 KUl9REpfgLhQw==
From: Yixun Lan <dlan@kernel.org>
Date: Wed, 02 Dec 2026 09:24:57 +0000
Subject: [PATCH] pmdomain: spacemit: Suppress driver bind interface
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQrCMBBA4auEWTsw+UGIV5EutBl1jKYlaUUIu
 btpXX6L9yoUzsIFTqpC5o8UmVKHPigYH5d0Z5TQDYbMUWtLSA6jxfmNa3pJiuic9Z6D0UQOejV
 nvsl3P56Hv8t6ffK4bBto7QfDl5EzcwAAAA==
X-Change-ID: 20261130-04-k3-pm-unlink-44399ed21004
To: Ulf Hansson <ulfh@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376; i=dlan@kernel.org;
 h=from:subject:message-id; bh=n1Ta7rhEPxwL52IRxqz88G+usM+hD3vfzNidq3ScGP8=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrD+Pr5a6WS0nMcYWILNIGjqmjS4g43wAQzY0aJ
 qPtpWsBMHOJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw/j6xsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2s7w/9GGCjSQhkLZ+DS6d5k1cgiD7kn/L61eX95j24DgHqsfoEq0NqbdEaZ
 2+snG1Esq2fCJH7zeNzZrKo71ENtRfpXZB4IBoTL5zWk/xgx5U9CHch7sGCRutkwJX2qENSDVi7
 OZXet5GlB5mp7Hr0vOju0fSDxUtu4/EDsbyZET3hajZbkniz5bqfwnfrzIrRlWkUa20oWELTyrh
 2jM6QE0Y1UBneIAe7j5Lem0Oa1923amcazaD4RiD9VqmYGCvv00DSPTD7MCRzZn1BoZPzljn5Cp
 Xz9E5uD1z9y18DT4GkdWKP59749GnKbW+TBpyXierDf12zycozClfyUCZ1ZElok27oFDzuwMboq
 sA5LjhHdXtWx6259RlL+e839GVlEheRAR+8qdIu95DTL2cZP/9udM1JduGsr3fwnx88tMwqgDOY
 IW0c0eEHRdMvb5FxpiqLQTcfQxDdkNv88P8vrIYmxRTSW65rIVlSrRi77vajHoANticdXhcdvaZ
 onDWgVtyOxv6fPWtkw9EqR1TZwVy6zOCEWNfOOsNcCgQ13fzbPjalKUXi06Cc49W/RRUQ3aHiwU
 hjE9f1dmehfThE/kjGEbLsCvH5J+/+R7UDxJBqKawsKR52AEkxE/nsFgZg8heVhSyebJqWmsSWp
 V5Zu+/PMuKkhlznpcLt4w4yZFB2Az0=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

Disable the unbind/bind interface for SpacemiT pmdomain driver, so
the sysfs interface of
 /sys/bus/auxiliary/drivers/spacemit_pm_domains/{bind,unbind}
will not be exposed to user space. It will avoid a kernel oops when
access pm_genpd_summary later if device detached.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Per discussion in this thread[1], Suggested by maintainer to 
disable the bind interface.

Link: https://patch.msgid.link/20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org [1]
---
 drivers/pmdomain/spacemit/spacemit-pm-domains.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pmdomain/spacemit/spacemit-pm-domains.c b/drivers/pmdomain/spacemit/spacemit-pm-domains.c
index 9d77d3f4c182..8f3f9027b0df 100644
--- a/drivers/pmdomain/spacemit/spacemit-pm-domains.c
+++ b/drivers/pmdomain/spacemit/spacemit-pm-domains.c
@@ -415,6 +415,9 @@ static struct auxiliary_driver spacemit_pm_domain_driver = {
 	.probe          = spacemit_pm_domain_probe,
 	.remove         = spacemit_pm_domain_remove,
 	.id_table       = spacemit_pm_domain_ids,
+	.driver		= {
+		.suppress_bind_attrs = true,
+	}
 };
 module_auxiliary_driver(spacemit_pm_domain_driver);
 

---
base-commit: 6d18e4c50cb03b45cd36e7dd837a503088a102d4
change-id: 20261130-04-k3-pm-unlink-44399ed21004

Best regards,
--  
Yixun Lan <dlan@kernel.org>

