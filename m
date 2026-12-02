Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188275;
	b=HsxpaWjenKNLk3ou1d1zE69+lnkUeWxS1/AXbUlNc/3bYisVg2yQNrtBeGIcX3rTXOmW
	 4KOF455oqkjq1EfLpuUEHPDfmLoP1XnSd1WwVjZO5XN9QgskyK4Js6MJ/j7q+U9xzMNU2
	 2pCKrj0H1JuX48Ed8bCvPY1TYqS61R9SF9SE64E3c/jSfGq2tu3lgl35wROLrrgtfsXRz
	 fUPnrOBh4g1zRE2z0AJU/ollUsC+D/pXEFGXo9cn8wBQOeFRJKqz28WV3TekNRMKSkkKp
	 6KrmASavw06XqLZ8UgW3ilI5zBsi/y4cRUr/HWfkIrwNPWbBIDnuWGRo/FKG0JnN8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188275;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=4HUIUkDBKAaPxPLhE9r6hhkC1GTOhI28uw/NRM3GDOA=;
	b=opEJLy4b9VXX57ltxNEbcdKOrlS2n+RmzvvqoQjjNxfEqfXx7ieQ/1Mo7Tj30vKxmPgR
	 jIGR2TdhFciM+8OKdriOiUqcnqL7FfRhPvqxVZ/K5oW0KU/jP+zQz5T6tsmnIjz8m7nq4
	 RzV1fHWbKu2NpNbMNdoKiHA4d/eCL+IDA16POmylf4wui2XlAYhE/7lu4PZLlMZX/3WrO
	 6E3vXL2lTgcY8ctEVXQt2zKg5fGvKZ0vs5pkM0n+3bDHv62m+vuFgybSEsW5ilAQU6UBV
	 qZXH3EZLRDLXvZZ1ZJQUuqY9cqxz8hXUCOjwGqMTMVqwDOhhJA3iK5kCwDzWb0ViR5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OV8cN61+;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548C6606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 05:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OV8cN61+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=4HUIUkDBKAaPxPLhE9r6hhkC1GTOhI28uw/NRM3GDOA=; b=O
	V8cN61+DxBvWANRu/OxrzbhMAIwZnru+NWI/pu3jKT5EDv9fqauyn+E80PozJcP3
	walsBw/8X6wN3qgtvoNvSG2TRyOb/X+KqKa8I/oVjwZnvc5+TEqUIL46W/7ihJ4p
	vL3Q5NJsuRBgle+5rQ0yfoygMOMLIY2Rw9Xt8Hz7Dk=
Received: from haoxiang_li2024$163.com (
 [240e:604:311:b4ab:3145:a0d6:3a92:4c91] ) by ajax-webmail-wmsvr-40-148
 (Coremail) ; Wed, 2 Dec 2026 13:09:36 +0800 (CST)
Date: Wed, 2 Dec 2026 13:09:36 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Zhongqiu Han" <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	ritesh.list@gmail.com, sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
	linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] cpufreq: powernv: Free the P-state reverse map on init
 failure and exit
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <d547d712-4c74-4748-910c-cee20699040d@oss.qualcomm.com>
References: <20261201160733.3570549-1-haoxiang_li2024@163.com>
 <d547d712-4c74-4748-910c-cee20699040d@oss.qualcomm.com>
X-NTES-SC: AL_Qu2SBP2Tt0ks4CGfZekfmUwSj+s8WsO0vf4i245fO5B+jCHr9Q4kZXxjF1Tp/OWvGgWrlx2bbRVF7eFdXZR0ZrIB/yobEOWn4w83mZE10orbxA==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <119685cc.41ed.1a235287f32.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:lCgvCgDnv90RqA9r1Rp6AA--.4694W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hHMO2sPqBFWEQAA3S
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkF0IDIwMjYtMTItMDIgMTI6Mjk6NDEsICJaaG9uZ3FpdSBIYW4iIDx6aG9uZ3FpdS5oYW5Ab3Nz
LnF1YWxjb21tLmNvbT4gd3JvdGU6Cgo+VGhpcyBpcyBhIHByZS1leGlzdGluZyBVQUY6IHdvcmtf
Zm4ocG93ZXJudl9jcHVmcmVxX3dvcmtfZm4oKSkgc2VuZHMKPnRocm90dGxlX2NoZWNrKCkgdmlh
IGFuIGFzeW5jIElQSSAod2FpdD0wKSwgd2hpY2ggY2FuIHJ1biBhZnRlcgo+Y2xlYW5fY2hpcF9p
bmZvKCkgZnJlZXMgY2hpcHNbXS4gZDBhNzJlZmFjODlkIGFkZGVkIGNhbmNlbF93b3JrX3N5bmMo
KSwKPmJ1dCB0aGF0IGRvZXMgbm90IHdhaXQgZm9yIHRoZSBJUEksIHNvIHRoZSBmaXggaXMgaW5j
b21wbGV0ZS4KPgo+SXQgc2VlbXMgdGhhdCB0aGlzIHBhdGNoIHNsaWdodGx5IHdpZGVucyBpdDog
YSBsYXRlIElQSSB0aGF0IHJhY2VzIHdpdGgKPmZyZWVfcHN0YXRlX3Jldm1hcCgpIGNhbiBub3cg
YWxzbyB0b3VjaCBhIGZyZWVkIHJldm1hcCBlbnRyeS4gSXQgbWlnaHQKPm1ha2Ugc2Vuc2UgdG8g
Zml4IHRoZSBJUEkgaXNzdWUgZmlyc3QgKG1heWJlIHVzaW5nIHdhaXQ9MSwgdGhvdWdoIHRoYXQK
Pm5lZWRzIHRvIGJlIGNoZWNrZWQpIGFuZCBwdXQgaXQgYmVmb3JlIHRoaXMgcGF0Y2guCj4KPlBs
ZWFzZSBjb25zaWRlciBpZiB3ZSBjYW4gZml4IGl0IGZpcnN0IChtYXliZSB1c2luZyB3YWl0PTEs
IG5lZWQgdG8KPmNoZWNrKSBhcyBwYXRjaCAxLzIgd2l0aCB0aGlzIHBhdGNoIGFzIDIvMi4KPgoK
VGhhbmtzIGZvciBwb2ludGluZyB0aGlzIG91dC4gSSdsbCB0YWtlIGEgbG9vay4KCkJlc3QgUmVn
YXJkcywKSGFveGlhbmcgTGkKCg==
