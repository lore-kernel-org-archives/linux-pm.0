Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798038258;
	b=35qdRPw5vwEVMoHmUXcASUAx1TEhXwiSb9insFdXipRas7VhBDl6ZuHj09RPjnVRWyIA
	 BdItOA51csbko5UVrMX87fmQFm2LtSSGIRhAYxNoOXZyoJ0LaOZUZAfD9kt7mw08qLav8
	 pWVv5SrgmTwl2FLbUa/RXK8B4TdNBeed1qrM3CiKEv4sg+1CHrDrg4JnlsQQT+eRiokwA
	 hOn5H4M/q8UU6VeyR/14aJ4zb8HsEfWCIE2yxfkzwDEnC6zrVF1txs9PV1WebLet/RVxo
	 N8aTEgYxf24z6QiLBg43/ECB+4Q9LroJRQOWgZ3T1qpS2bLoghwCJ0pbu08RhYfGL3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=;
	b=eDKj4T57+kNSZqDayPkXN7l/xAis0VNjBZt9h8lsflg1m+DK1ToGhoK+Mh63pPwq5asV
	 ciUsHXZVD7rtPPA2rmrM0LSpPjImCpQjbXvh1FeSa/eulGCYudoFnmkTFWl7HoDDPtTRz
	 dJnIaKdWkN0Lf8oM7D67tHdQ3ij2K968/xRCG9Een82Y30vdxXItVDn0ltMU3FhvFKKqx
	 WICAGGIlHJ7az4mEAD9WD0rz1elqTJwM2RWJ4SLO2nMiOeDFe29KOp1PXlGxvcIhkwDfT
	 AwljWtpozr/fb5GWnorhhr+cGAPhHp+3nQ62qPZZJ/8FuYfK0aiFNgm7zb0x5e3gsfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKNZpiSc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC18606A336
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 15:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC18606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKNZpiSc
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b90929cf7bso4868137b3.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:04:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798038256; cv=none;
        d=google.com; s=arc-20260327;
        b=cJLqL9YTPo55zdwCQJMsj2PTVD//gnNmL+Dawsxr31dkvknK1fZ+FY18/e3aBAAtSK
         XlcPmWAHIQlYn7uFj/GRe+dN+X3jp8u/5Na7HHyVsO7IKJx3NSWeE3ugs9YcmtnpZNB8
         T3ktDPsg7rsDaMN3SMspi0HtTt95saO8DXU/p8IKZ0rWP0i7JujQPXUcFYlARHGTgsgZ
         Sac5snDJ8x+NSGfmUUvO9+RZYAK8FP9RaszAisLI7CciRg4IhwAvy1Soufpa5bC87QqZ
         t1lxK790h/kCZ6ahPlmT+RBFcreFnPnpL+M3j3Z1xgUZN5FGDZVObI9TD0eekGVypHj+
         +HvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=;
        fh=V+MWse61sIYvq9s6bGLgWu8Wa2VzmYlMqqSWhdpcPJU=;
        b=ke++6bhQO4PMrYKSz4YACfZ2buYX6dsUOvSMmHr/ayZNdeV5ptA3dT4IKYfP8ePJs+
         qp2CxdGP4E06KVhWW/6uhObv8LNEfEgECiJgHuClpB+gf9Ly2nWVCoDh0kCR1lkQUWRK
         QvHBaV4K//o8iZ8kDeuXz/8pWss6Y+DJCwOU86huw0hrjeoFzb3jHy13Wb7RbC10qc8H
         BHkwWVflNqXQzWcs+GW8hPqCzUDZDkC5KtMT16pxjZTky1cNdGfCd/P+m4+mf6KF9SaB
         s9KT/cMgYj8tEiQADcjWzI+n+pXG3I9yZWHLCUaFxGQMsIVVj8dvrHFPDOEQl1WJ0Cjg
         n/uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038256; x=1798643056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=;
        b=hKNZpiScXLJ605UyPHIqSZoqL8ARB79VbLkE0whL3JSKRkSL9+73AVWg1VXJ9edc4v
         E8ZmKFL0Ej7KHE10OsmNHf7QWulszsrf34yQ6t3+GqXMKvjDD11F8fRC/PBIeOIFeMNT
         twv7IPsX71E67TWT3Lzb9X89mlQtblyeJFB6YKGu2DM2mTwqkj/cYuHw0H/+D4HeHzRA
         b0H9JNXEb8dM/d7ZtJMITB1UYJjb890Bm8OIUNTHGVpvwp5sJBCwenV4IYZ88Fs+rHeJ
         QFh0tGMNWHuwQE/wQunLdyimF6vOTFsWR2EtTIkqyyZAAL2IHjL9kUbW0FLs8Cy6XXKL
         6HIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038256; x=1798643056;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=;
        b=WxH4lOlCpOyAF332hVgFSJdfBIZoiTwxgr8Tzt0rg9ip371ah97qoE5h6jxAXPJ7C/
         93KU9XVPA01C/sJz5ZHK0jE2ULzjj/PvS8Iq06bXkU4i8MhAw2iN+u/w8YMciVXDpNUR
         3jFSm+eJs1n0WerRI5kTQBRvx+2gB1RcZEeXQen4fLLxy2lAucQAVdWmBUAq/nTogyOl
         gpj5+RoQszwN9FzqmCOeq2vJXJ5niWkDR+X6WjeWnFmJnaBY+0WpjRBX9Vtj6ZYkEGuY
         DuNChfT2q638UiOl/RgfW5LQppca7Q6sC1ndDmKm6BYVWeQ5STnNQDFZiH1a2H2jcQVc
         GFuA==
X-Forwarded-Encrypted: i=1; AL+hErGdSeRa5ur5pL0rJJ/rzPC9SkN0FTduQtkbQMvxAECprXt+MvKMnhrY2jMItuA438x1rIb0IbiUpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEROGYbz2FH5IC+VmfH7hWvjchEHwXcQMDsR132Btpu4oGJXdm8
	B4bWGYkTsOYBUROV6gE7iAJdqgLNBvvyAJ0KLa2LTv/u/nSJsGqTrLvgO6xpjH12BKUb4EvTgzn
	Fwi5p/aQheruOtxa1yWn8w+uSIj7j7DA=
X-Gm-Gg: AZFdTZePn/fnexFtODC2pCirBCjpwUdfWIKC0LxBr1C6en29aOolvBQbedSV91HrcWv
	jVwapIeLOBOe15CCxpHV077K2cnN4e+2iPiPoeA1iHlicHhUsgAgkUpJzIvG7mfxlaGHdutsGXE
	Es3oUlCwrR1W0LeBk+27Pw9N2+jOZN84659T27uAU/UBxOC2ObTjZBe9Kys3DocF6HCJP+cX4VG
	1AMIyInQs52ov96GxpIHjpMjE4gNLgtGtdrseUgk1IZpLQ1vuB9Bet1ElbN6QStZaKjPvPk5wqX
	jV0RAe7tLdwszBtV38/H0X4y4RH4o36J7omm7AqOkfW2MEio8aMFtGdhWB0BYlkyy/iocDGl5Z+
	NoM13Xe29tGHIAkvmgxbrTiRZeL2qwID3kc+cVxiPIDr0R4+b+b2QSz9UeP8=
X-Received: by 2002:a05:690c:a20c:10b0:8b9:fe5:4419 with SMTP id
 00721157ae682-8b9192dba31mr12283157b3.51.1798038256201; Wed, 23 Dec 2026
 07:04:16 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164128.4065204-1-l1za0.sec@gmail.com> <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
In-Reply-To: <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 23:03:59 +0800
X-Gm-Features: Aa3M54o_T63rQDlkAt76Ta7henJ4HGih8Y5DvQS5PZNoP028KVnNdcME0nmIo6c
Message-ID: <CAAwbnpcZURbp=AdN+tikj7V=2yXjW47yRBjCFES6kMURCjTemw@mail.gmail.com>
Subject: Re: [PATCH] interconnect: exynos: register QoS request before adding node
To: s.nawrocki@samsung.com, a.swigon@samsung.com, djakov@kernel.org, 
	krzk@kernel.org, peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com, johan+linaro@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 3:23=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:41=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
> >
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > icc_node_add() can invoke the provider's set callback to synchronize th=
e
> > initial bandwidth. The Exynos callback updates priv->qos_req, but the
> > request is currently registered only after the node is added. This make=
s
> > the update fail and triggers a warning about an inactive PM QoS request
> > when the provider is probed.
> >
> > Register the request before adding the node. If registration fails,
> > destroy the newly created node directly, since it has not yet been adde=
d
> > to the provider. Keep the existing cleanup for failures after node
> > registration.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM Q=
oS error path")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
> >  drivers/interconnect/samsung/exynos.c | 9 ++++++---
> >  1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconne=
ct/samsung/exynos.c
> > index 00c81b7..107f5a9 100644
> > --- a/drivers/interconnect/samsung/exynos.c
> > +++ b/drivers/interconnect/samsung/exynos.c
> > @@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform=
_device *pdev)
> >                 priv->bus_clk_ratio =3D EXYNOS_ICC_DEFAULT_BUS_CLK_RATI=
O;
> >
> >         icc_node->data =3D priv;
> > -       icc_node_add(icc_node, provider);
> >
> >         /*
> >          * Register a PM QoS request for the parent (devfreq) device.
> > @@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform=
_device *pdev)
> >         ret =3D dev_pm_qos_add_request(bus_dev, &priv->qos_req,
> >                                      DEV_PM_QOS_MIN_FREQUENCY, 0);
> >         if (ret < 0)
> > -               goto err_node_del;
> > +               goto err_node_destroy;
> > +
> > +       icc_node_add(icc_node, provider);
> >
> >         icc_parent_node =3D exynos_icc_get_parent(bus_dev->of_node);
> >         if (IS_ERR(icc_parent_node)) {
> > @@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platfor=
m_device *pdev)
> >
> >  err_pmqos_del:
> >         dev_pm_qos_remove_request(&priv->qos_req);
> > -err_node_del:
> >         icc_nodes_remove(provider);
> > +       return ret;
> >
> > +err_node_destroy:
> > +       icc_node_destroy(pdev->id);
> >         return ret;
> >  }
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0
>
> Please hold off on applying this patch for now. I need to properly reprod=
uce
> and verify the issue before resending it.
>
> Sorry for the inconvenience.

We have validated this patch with a runtime reproducer and
confirmed that it fixes the initial PM QoS update failure when the
Exynos interconnect node is registered. The test results are provided below=
.

Testing:

Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64
guest (q35, 512 MiB RAM, one vCPU) with the required Exynos
interconnect, device-tree, PM QoS, module and function tracing
options enabled. No sanitizer build was used.

Since the guest has no Exynos hardware, a small fixture module
reproduces the relevant platform-device relationship by registering
an exynos-generic-icc child under a parent carrying a minimal
device-tree node (bus-dmc). The Exynos driver and interconnect
core remain unmodified.

The test enables function tracing for exynos_generic_icc_set and
loads the fixture module. Before the patch, all five fresh QEMU
boots triggered the warning __dev_pm_qos_update_request() called
for unknown object, with the stack showing dev_pm_qos_update_request()
being called from exynos_generic_icc_set() during icc_node_add().
The driver also reported failed to update PM QoS of bus-dmc (src).

With the patch applied, ten fresh QEMU boots using the same frozen
initramfs produced no warnings or PM QoS update errors. Function
tracing confirmed that exynos_generic_icc_set() was still called
from icc_node_add(), and the bus-dmc node appeared in
interconnect_summary.

The full reproducer (including the build/run helper scripts):
=3D=3D=3D=3D=3D init.c =3D=3D=3D=3D=3D

/*
 * Static init process for a disposable QEMU guest.
 *
 * It arms function tracing for the Exynos interconnect callbacks, loads th=
e
 * platform-device fixture module, and reports what the kernel did.  The
 * definitive symptom is the kernel warning emitted by the device PM QoS co=
re;
 * the function trace and interconnect debugfs summary show whether the pro=
be
 * path was reached when no warning appears.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/klog.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <unistd.h>

#ifndef SYS_finit_module
#define SYS_finit_module 313
#endif

static void say(const char *format, ...)
{
char buffer[4096];
va_list args;
int length;

va_start(args, format);
length =3D vsnprintf(buffer, sizeof(buffer), format, args);
va_end(args);
if (length <=3D 0)
return;
if ((size_t)length >=3D sizeof(buffer))
length =3D (int)sizeof(buffer) - 1;
(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void mount_filesystem(const char *source, const char *target,
    const char *type)
{
int result;

(void)mkdir(target, 0755);
errno =3D 0;
result =3D mount(source, target, type, 0, NULL);
say("MOUNT type=3D%s target=3D%s rc=3D%d errno=3D%d\n", type, target,
   result, result < 0 ? errno : 0);
}

static int write_text(const char *path, const char *text)
{
int fd;
ssize_t length =3D (ssize_t)strlen(text);

fd =3D open(path, O_WRONLY | O_CLOEXEC);
if (fd < 0) {
say("WRITE_OPEN_FAILED path=3D%s errno=3D%d\n", path, errno);
return -1;
}
errno =3D 0;
if (write(fd, text, (size_t)length) !=3D length) {
say("WRITE_FAILED path=3D%s errno=3D%d\n", path, errno);
close(fd);
return -1;
}
close(fd);
say("WRITE_OK path=3D%s\n", path);
return 0;
}

static char *read_file(const char *path, size_t limit, size_t *length_out)
{
size_t capacity =3D 4096, used =3D 0;
char *buffer =3D malloc(capacity + 1);
int fd;

if (!buffer)
return NULL;
fd =3D open(path, O_RDONLY | O_CLOEXEC);
if (fd < 0) {
say("READ_OPEN_FAILED path=3D%s errno=3D%d\n", path, errno);
free(buffer);
return NULL;
}
for (;;) {
ssize_t got;

if (used =3D=3D capacity) {
char *grown;

if (capacity >=3D limit)
break;
if (capacity * 2 > limit)
capacity =3D limit;
else
capacity *=3D 2;
grown =3D realloc(buffer, capacity + 1);
if (!grown) {
free(buffer);
close(fd);
return NULL;
}
buffer =3D grown;
}
got =3D read(fd, buffer + used, capacity - used);
if (got < 0) {
if (errno =3D=3D EINTR)
continue;
say("READ_FAILED path=3D%s errno=3D%d\n", path, errno);
break;
}
if (got =3D=3D 0)
break;
used +=3D (size_t)got;
}
close(fd);
buffer[used] =3D '\0';
if (length_out)
*length_out =3D used;
return buffer;
}

static int count_substring(const char *haystack, const char *needle)
{
int count =3D 0;
size_t needle_length =3D strlen(needle);

if (!needle_length)
return 0;
while ((haystack =3D strstr(haystack, needle)) !=3D NULL) {
count++;
haystack +=3D needle_length;
}
return count;
}

int main(void)
{
char *trace_buffer =3D NULL, *summary =3D NULL, *klog =3D NULL;
size_t trace_length =3D 0, summary_length =3D 0;
int module_fd, module_rc;
int trace_dir_ok;
const char *trace_dir =3D "/trace";
int trace_used =3D 0;

say("ICC_TEST_BEGIN\n");
mount_filesystem("proc", "/proc", "proc");
mount_filesystem("sysfs", "/sys", "sysfs");
mount_filesystem("debugfs", "/debug", "debugfs");
mount_filesystem("tracefs", "/trace", "tracefs");

if (access("/trace/current_tracer", F_OK) !=3D 0)
trace_dir =3D "/debug/tracing";
trace_dir_ok =3D access("/trace/current_tracer", F_OK) =3D=3D 0 ||
      access("/debug/tracing/current_tracer", F_OK) =3D=3D 0;
say("TRACE_DIR=3D%s usable=3D%d\n", trace_dir, trace_dir_ok);

if (trace_dir_ok) {
char path[256];

snprintf(path, sizeof(path), "%s/tracing_on", trace_dir);
write_text(path, "0\n");
snprintf(path, sizeof(path), "%s/current_tracer", trace_dir);
write_text(path, "nop\n");

/* Show whether the compiler kept the callback name. */
snprintf(path, sizeof(path), "%s/available_filter_functions",
trace_dir);
trace_buffer =3D read_file(path, 8U * 1024U * 1024U, &trace_length);
if (trace_buffer) {
say("AVAILABLE_FILTER_FUNCTIONS_BYTES=3D%zu\n",
   trace_length);
say("AVAILABLE_HAS_SET=3D%d\n",
   strstr(trace_buffer,
  "exynos_generic_icc_set") !=3D NULL);
free(trace_buffer);
trace_buffer =3D NULL;
}

snprintf(path, sizeof(path), "%s/set_ftrace_filter", trace_dir);
write_text(path, "exynos_generic_icc_set\n");
snprintf(path, sizeof(path), "%s/current_tracer", trace_dir);
write_text(path, "function\n");
snprintf(path, sizeof(path), "%s/tracing_on", trace_dir);
write_text(path, "1\n");
trace_used =3D 1;
}

errno =3D 0;
module_fd =3D open("/harness.ko", O_RDONLY | O_CLOEXEC);
if (module_fd < 0) {
say("MODULE_OPEN_FAILED errno=3D%d\n", errno);
} else {
errno =3D 0;
module_rc =3D (int)syscall(SYS_finit_module, module_fd, "", 0);
say("MODULE_LOAD rc=3D%d errno=3D%d\n", module_rc,
   module_rc < 0 ? errno : 0);
close(module_fd);
}

if (trace_used) {
char path[256];

snprintf(path, sizeof(path), "%s/tracing_on", trace_dir);
write_text(path, "0\n");
snprintf(path, sizeof(path), "%s/trace", trace_dir);
trace_buffer =3D read_file(path, 4U * 1024U * 1024U,
&trace_length);
if (trace_buffer) {
say("TRACE_BYTES=3D%zu\n", trace_length);
say("TRACE_SET_CALLS=3D%d\n",
   count_substring(trace_buffer,
   "exynos_generic_icc_set"));
say("TRACE_SET_FROM_ICC_NODE_ADD=3D%d\n",
   count_substring(trace_buffer,
   "exynos_generic_icc_set <-icc_node_add"));
say("TRACE_SET_FROM_ICC_SYNC_STATE=3D%d\n",
   count_substring(trace_buffer,
   "exynos_generic_icc_set <-icc_sync_state"));
say("TRACE_DUMP_BEGIN\n%s\nTRACE_DUMP_END\n",
   trace_buffer);
free(trace_buffer);
trace_buffer =3D NULL;
}
}

summary =3D read_file("/debug/interconnect/interconnect_summary",
   1024U * 1024U, &summary_length);
if (summary) {
say("ICC_SUMMARY_BYTES=3D%zu\n", summary_length);
say("ICC_SUMMARY_HAS_BUS=3D%d\n",
   strstr(summary, "bus-dmc") !=3D NULL ||
   strstr(summary, "bus_dmc") !=3D NULL);
say("ICC_SUMMARY_BEGIN\n%s\nICC_SUMMARY_END\n", summary);
free(summary);
summary =3D NULL;
}

klog =3D malloc(2U * 1024U * 1024U + 1U);
if (klog) {
int klog_bytes =3D klogctl(3 /* SYSLOG_ACTION_READ_ALL */, klog,
2 * 1024 * 1024);

if (klog_bytes < 0) {
say("KLOG_READ_FAILED errno=3D%d\n", errno);
} else {
char *warning;

klog[klog_bytes] =3D '\0';
warning =3D strstr(klog, "WARNING:");
say("KLOG_BYTES=3D%d\n", klog_bytes);
say("KLOG_WARNING_COUNT=3D%d\n",
   count_substring(klog, "WARNING:"));
say("KLOG_UNKNOWN_OBJECT=3D%d\n",
   count_substring(klog,
   "called for unknown object"));
say("KLOG_HAS_PM_QOS_FRAME=3D%d\n",
   count_substring(klog,
   "__dev_pm_qos_update_request"));
say("KLOG_HAS_SET_FRAME=3D%d\n",
   count_substring(klog, "exynos_generic_icc_set"));
if (warning) {
size_t left =3D (size_t)(klog + klog_bytes -
      warning);

if (left > 6000)
left =3D 6000;
say("KLOG_WARN_BEGIN\n%.*s\nKLOG_WARN_END\n",
   (int)left, warning);
}
}
free(klog);
}

say("ICC_TEST_END\n");
fflush(stdout);
sync();
(void)reboot(RB_POWER_OFF);
for (;;)
pause();
return 0;
}

=3D=3D=3D=3D=3D icc_probe_harness.c =3D=3D=3D=3D=3D

/*
 * Test fixture for the Exynos generic interconnect probe.
 *
 * The driver is normally instantiated by the Exynos bus devfreq driver on
 * Samsung SoC device trees.  This module provides the same platform-device
 * relation on a generic QEMU guest: a parent device carrying the bus
 * device-tree node and a child platform device named "exynos-generic-icc".
 * The target driver and the interconnect core run unmodified.
 */
#include <linux/err.h>
#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/of.h>
#include <linux/of_fdt.h>
#include <linux/platform_device.h>

#include "harness_dtb.h"

static struct platform_device *fixture_parent;
static struct platform_device *fixture_child;

static int __init fixture_init(void)
{
struct device_node *root =3D NULL;
struct device_node *node;
struct platform_device *parent;
int ret;

if (!of_fdt_unflatten_tree((const unsigned long *)harness_dtb, NULL,
  &root) || !root) {
pr_err("ICC_HARNESS: failed to unflatten device tree\n");
return -ENODEV;
}

node =3D of_get_child_by_name(root, "bus-dmc");
if (!node) {
pr_err("ICC_HARNESS: bus-dmc node not found\n");
return -ENODEV;
}

parent =3D platform_device_alloc("exynos-bus-fixture",
      PLATFORM_DEVID_NONE);
if (!parent) {
of_node_put(node);
return -ENOMEM;
}

ret =3D platform_device_add(parent);
if (ret) {
platform_device_put(parent);
of_node_put(node);
return ret;
}
fixture_parent =3D parent;

/*
* The node comes from an unflattened test blob and has no sysfs kobject.
* Attach it after device_add() so the device core does not try to create
* an of_node symlink for it; the target driver reads it during probe.
*/
parent->dev.of_node =3D node;

fixture_child =3D platform_device_register_data(&parent->dev,
     "exynos-generic-icc",
     PLATFORM_DEVID_AUTO,
     NULL, 0);
if (IS_ERR(fixture_child)) {
ret =3D PTR_ERR(fixture_child);
fixture_child =3D NULL;
platform_device_unregister(fixture_parent);
fixture_parent =3D NULL;
return ret;
}

pr_info("ICC_HARNESS: exynos interconnect platform device registered\n");
return 0;
}

static void __exit fixture_exit(void)
{
if (fixture_child)
platform_device_unregister(fixture_child);
if (fixture_parent)
platform_device_unregister(fixture_parent);
}

module_init(fixture_init);
module_exit(fixture_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Platform-device fixture for Exynos interconnect
probe testing");

=3D=3D=3D=3D=3D icc_probe_harness.dts =3D=3D=3D=3D=3D

/dts-v1/;

/ {
#address-cells =3D <1>;
#size-cells =3D <1>;

bus-dmc {
#interconnect-cells =3D <0>;
samsung,data-clock-ratio =3D <4>;
};
};

=3D=3D=3D=3D=3D Kbuild =3D=3D=3D=3D=3D

obj-m +=3D icc_probe_harness.o
ccflags-y +=3D -I$(src)

=3D=3D=3D=3D=3D build.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
# Build the static init, the Exynos interconnect probe fixture module and t=
he
# initramfs.  KERNEL_BUILD must point at a prepared build directory whose
# .config provides COMPILE_TEST, OF, PM, INTERCONNECT_EXYNOS, MODULES, BUG =
and
# the function tracer.
set -euo pipefail

here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=3D${KERNEL_BUILD:?set KERNEL_BUILD to the kernel build directory}
cc=3D${CC:-gcc}
out=3D"$here/artifacts"
stage=3D"$out/module-src"

mkdir -p "$out"
rm -rf "$stage"
mkdir -p "$stage"

"$cc" -static -O2 -Wall -Wextra -Werror -o "$out/init" "$here/init.c"
file "$out/init"
sha256sum "$out/init"

dtc=3D$(command -v dtc || true)
if [ -z "$dtc" ]; then
dtc=3D"$kernel/scripts/dtc/dtc"
fi
test -x "$dtc" || { echo "dtc not found; install device-tree-compiler"
>&2; exit 1; }
"$dtc" -I dts -O dtb -o "$out/icc_probe_harness.dtb" \
"$here/icc_probe_harness.dts"
sha256sum "$out/icc_probe_harness.dtb"

cp "$here/icc_probe_harness.c" "$here/Kbuild" "$stage/"
python3 - "$out/icc_probe_harness.dtb" > "$stage/harness_dtb.h" <<'PY'
import sys

data =3D open(sys.argv[1], "rb").read()
print("static const unsigned char harness_dtb[] __aligned(8) =3D {")
for offset in range(0, len(data), 12):
    print("\t" + ", ".join("0x%02x" % byte for byte in
data[offset:offset + 12]) + ",")
print("};")
print("static const unsigned int harness_dtb_len __maybe_unused =3D %d;"
% len(data))
PY
make -C "$kernel" M=3D"$stage" modules
cp "$stage/icc_probe_harness.ko" "$out/harness.ko"
sha256sum "$out/harness.ko"

root=3D"$out/initramfs-root"
rm -rf "$root"
mkdir -p "$root"
cp "$out/init" "$root/init"
cp "$out/harness.ko" "$root/harness.ko"
chmod 0755 "$root/init"
chmod 0644 "$root/harness.ko"
touch -d @0 "$root" "$root/init" "$root/harness.ko"

(
cd "$root"
find . -print0 | LC_ALL=3DC sort -z | cpio --null -o --format=3Dnewc --owne=
r=3D0:0
) | gzip -n -9 > "$out/initramfs.cpio.gz"
sha256sum "$out/initramfs.cpio.gz"
gzip -t "$out/initramfs.cpio.gz"
rm -rf "$root"

=3D=3D=3D=3D=3D run-qemu.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
# Run one already-built kernel in a fresh networkless QEMU software guest.
set -uo pipefail

here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=3D${1:?missing bzImage}
log=3D${2:?missing output log}
extra=3D${3:-}
limit=3D${QEMU_TIMEOUT_SECONDS:-50}

mkdir -p "$(dirname -- "$log")"
test -r "$kernel"
test -r "$here/artifacts/initramfs.cpio.gz"

set +e
timeout --foreground --signal=3DTERM --kill-after=3D2s "${limit}s" \
qemu-system-x86_64 \
-machine q35 -accel tcg -cpu max -m 512M -smp 1 \
-kernel "$kernel" -initrd "$here/artifacts/initramfs.cpio.gz" \
-append "console=3DttyS0 rdinit=3D/init panic=3D1 loglevel=3D6 $extra" \
-display none -serial stdio -monitor none -no-reboot \
-nic none \
</dev/null >"$log" 2>&1
rc=3D$?
set -e

printf 'QEMU_EXIT=3D%s\n' "$rc" | tee -a "$log"
exit "$rc"

Best regards,
Haocheng, Yihe
